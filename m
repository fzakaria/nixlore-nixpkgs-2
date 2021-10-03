From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Waydroid
Date: Sun, 03 Oct 2021 21:22:31 +0000
Message-ID: <140200.c933027754@nixpkgs.nixlore.dev>
In-Reply-To: <140200@nixpkgs.nixlore.dev>
References: <140200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140200#issuecomment-933027754
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try:
```nix
{ boot.kernelPackages = pkgs.linuxPackages_xanmod; }
```

you'll also have to copy/symlink share/waydroid/gbinder.d into /etc
