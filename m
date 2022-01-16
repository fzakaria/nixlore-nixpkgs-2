From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Sun, 16 Jan 2022 22:57:37 +0000
Message-ID: <125600.rc785532756@nixpkgs.nixlore.dev>
In-Reply-To: <125600.patch.38be52e60801@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev> <125600.patch.38be52e60801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#discussion_r785532756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/anbox.nix b/nixos/modules/virtualisation/anbox.nix
> @@ -25,6 +29,28 @@ let
> [...]
> +    { runCommandNoCC, squashfsTools }:
> +
> +    runCommandNoCC "${cfg.image.name}-modified.img" {
> +      nativeBuildInputs = [
> +        squashfsTools
> +      ];
> +    } ''
> +      echo "→ Extracting Anbox root image..."

```suggestion
      echo "-> Extracting Anbox root image..."
```
we shouldn't use special unicode characters
