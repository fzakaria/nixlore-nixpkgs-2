From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Wed, 24 Mar 2021 22:04:32 +0000
Message-ID: <112434.rc600904713@nixpkgs.nixlore.dev>
In-Reply-To: <112434.patch.57542662e9f1@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev> <112434.patch.57542662e9f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#discussion_r600904713
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cle/default.nix b/pkgs/development/python-modules/cle/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  version = "9.0.6281";
> +
> +  # Binary files from https://github.com/angr/binaries (only used for testing and only here)
> +  binaries = fetchFromGitHub {
> +    owner = "angr";
> +    repo = "binaries";
> +    rev = "v${version}";
> +    sha256 = "1p1rsv11jc0byzw532m12m5sn2akrhbibm2379cg3xgq4yi6hx9l";

I get

```
hash mismatch in fixed-output derivation '/nix/store/07ig5r0nkagf5ycsp91q0zikpyvl6m5g-source':
  wanted: sha256:1p1rsv11jc0byzw532m12m5sn2akrhbibm2379cg3xgq4yi6hx9l
  got:    sha256:1qlrxfj1n34xvwkac6mbcc7zmixxbp34fj7lkf0fvp7zcz1rpla1
```
