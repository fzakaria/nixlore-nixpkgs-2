From: "PedroRegisPOAR" <PedroRegisPOAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.xorg.libX11 doesn't compile
Date: Thu, 29 Sep 2022 23:59:33 +0000
Message-ID: <103195.c1262948316@nixpkgs.nixlore.dev>
In-Reply-To: <103195@nixpkgs.nixlore.dev>
References: <103195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103195#issuecomment-1262948316
X-GitHub-Login: PedroRegisPOAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### For the ones in future (using flakes)


Locked URL (run `nix flake metadata nixpkgs` to obtain that for your nixpkgs):
```bash
nix build github:NixOS/nixpkgs/c4d0026e7346ad2006c2ba730d5a712c18195aab#pkgsStatic.xorg.libX11
```

Whatever is your nixpkgs:
```bash
nix build nixpkgs#pkgsStatic.xorg.libX11
```
