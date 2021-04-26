From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: isl: make musl/bootstrap package bit-by-bit reproducible
Date: Mon, 26 Apr 2021 11:01:17 +0000
Message-ID: <106587.c826740707@nixpkgs.nixlore.dev>
In-Reply-To: <106587@nixpkgs.nixlore.dev>
References: <106587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106587#issuecomment-826740707
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 13598220a699ec9039323aa79e8145d902657b5e is merged into master now, `isl` reproduces fine for me 🙂 

```
nix build --rebuild -L 'github:nixos/nixpkgs/45e57e917d623aa71e9e72947cf9c2dae4f015dc#isl_0_20'
```
