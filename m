From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pyunbound: 1.9.3 -> 1.13.1 and fix build
Date: Thu, 05 Aug 2021 22:02:50 +0000
Message-ID: <132811.c893836371@nixpkgs.nixlore.dev>
In-Reply-To: <132811@nixpkgs.nixlore.dev>
References: <132811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132811#issuecomment-893836371
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stale substiute was a valid warning, there were no reference to `libdir=/build/[...]` in `_unbound.la` but the correct path refering the nix store is present as far as I can see it.
