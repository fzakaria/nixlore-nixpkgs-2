From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crystal fails to compile on macos
Date: Sun, 20 Nov 2022 15:14:57 +0000
Message-ID: <164648.c1321157873@nixpkgs.nixlore.dev>
In-Reply-To: <164648@nixpkgs.nixlore.dev>
References: <164648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164648#issuecomment-1321157873
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, trying to use the precompiled 1.2.0 to build 1.2.2 on x86_64 gives me a linker error, looks like that's not that simple. I'm just going to make a PR that removes the broken flag for aarch64-darwin in a bit.
