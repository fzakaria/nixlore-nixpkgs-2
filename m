From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 5.5 -> 5.9.8
Date: Fri, 13 Nov 2020 08:31:42 +0000
Message-ID: <103575.c726602522@nixpkgs.nixlore.dev>
In-Reply-To: <103575@nixpkgs.nixlore.dev>
References: <103575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103575#issuecomment-726602522
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It already does that and that is the point of using `linux_latest.meta.branch` instead of just `"5.9"`. For example, if I set `linuxPackages_latest = linuxPackages_5_8;`:
```
building '/nix/store/fqpaxff37372b2ink07dmmvwg8qzm41f-linux-5.8.tar.xz.drv'...
hash mismatch in fixed-output derivation '/nix/store/iza414nkp6plgrj4chzhwhhpaikzdjpk-linux-5.8.tar.xz':
  wanted: sha256:01hsddf4sf9q5l1innyyl34b51y48v5wi34qpr421gsh2bpa8f9j
  got:    sha256:1xgibkwb1yfl6qdlbxyagai0qc1pk5ark7giz1512hh6ma353xz7
```
