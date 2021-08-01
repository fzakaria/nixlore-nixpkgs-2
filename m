From: "kwaerner" <kwaerner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: samba-tool crashes (missing dependencies)
Date: Sun, 01 Aug 2021 21:35:41 +0000
Message-ID: <132355.c890590566@nixpkgs.nixlore.dev>
In-Reply-To: <132355@nixpkgs.nixlore.dev>
References: <132355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132355#issuecomment-890590566
X-GitHub-Login: kwaerner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also tested on current master (151c2f5) with identical results:
```console
nix-shell --packages samba4Full -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz --command samba-tool
```

I am currently using an overlay to fix this, but compile times on aarch64 are really long. It also affects things like zfs and forces a recompile of those as well.
