From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stratisd: init at 3.2.2
Date: Wed, 03 Aug 2022 23:36:35 +0000
Message-ID: <184675.rc937219159@nixpkgs.nixlore.dev>
In-Reply-To: <184675.patch.498ba41a450a@nixpkgs.nixlore.dev>
References: <184675@nixpkgs.nixlore.dev> <184675.patch.498ba41a450a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184675#discussion_r937219159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/stratisd/default.nix b/pkgs/tools/filesystems/stratisd/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +    owner = "stratis-storage";
> +    repo = finalAttrs.pname;
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-u21mTgg36RzccJe7RQiR/MF5lFs6vmjXOkaGaHNdB+4=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs) src;

```suggestion
    inherit src;
```
