From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mchprs: init at 0.4.1, nixos/mchprs: init module
Date: Sat, 01 Jul 2023 14:04:46 +0000
Message-ID: <240913.rc1248857067@nixpkgs.nixlore.dev>
In-Reply-To: <240913.patch.4f822ac9fd94@nixpkgs.nixlore.dev>
References: <240913@nixpkgs.nixlore.dev> <240913.patch.4f822ac9fd94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240913#discussion_r1248857067
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mchprs/default.nix b/pkgs/games/mchprs/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "hematite-nbt-0.5.2" = "sha256-knBmH/32JJclhFZbKTNx5XgLSQ2rIrXUGu8uoAHAXMk=";
> +    };
> +  };
> +
> +  # Rust nightly features are needed for the `pattern` feature of the dependency `regex`
> +  RUSTC_BOOTSTRAP = true;

```suggestion
  RUSTC_BOOTSTRAP = 1;
```
