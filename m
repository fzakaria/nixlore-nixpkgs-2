From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.bip_utils: 2.2.1 -> 2.7.0
Date: Sat, 08 Oct 2022 16:18:28 +0000
Message-ID: <194954.rc990659908@nixpkgs.nixlore.dev>
In-Reply-To: <194954.patch.ff5c758289b2@nixpkgs.nixlore.dev>
References: <194954@nixpkgs.nixlore.dev> <194954.patch.ff5c758289b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194954#discussion_r990659908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-sr25519-bindings/default.nix b/pkgs/development/python-modules/py-sr25519-bindings/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +        url = "https://github.com/polkascan/py-sr25519-bindings/commit/7703d229152d6f39d5a0ab5a9928dfe1239b9aad.patch";
> +        hash = "sha256-HleuiUDBwBuPwjSBcMwnfPlkHjqjcEHDJvkoV+GkJ5s=";
> +      })
> +    ];
> +  };
> +
> +  nativeBuildInputs = [
> +  ] ++ (with rustPlatform; [

```suggestion
  nativeBuildInputs = with rustPlatform; [
```
