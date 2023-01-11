From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dumb-init: fix dynamic compilation
Date: Wed, 11 Jan 2023 09:19:24 +0000
Message-ID: <210030.c1378452020@nixpkgs.nixlore.dev>
In-Reply-To: <210030@nixpkgs.nixlore.dev>
References: <210030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210030#issuecomment-1378452020
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now there is just the problem that the glibc && static package set (`crossSystem = { config = "x86_64-unknown-linux-gnu"; isStatic = true; };` is broken, but that is for someone else to fix.
People who want fully static builds of dumb-init from nixpkgs can still use pkgsStatic with musl.

Thanks!
