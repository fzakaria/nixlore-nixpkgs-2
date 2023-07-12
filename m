From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ra-multiplex: init at 0.2.2
Date: Wed, 12 Jul 2023 23:11:20 +0000
Message-ID: <239157.rc1261807937@nixpkgs.nixlore.dev>
In-Reply-To: <239157.patch.36625c84a76a@nixpkgs.nixlore.dev>
References: <239157@nixpkgs.nixlore.dev> <239157.patch.36625c84a76a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239157#discussion_r1261807937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16730,6 +16730,8 @@ with pkgs;
>  
>    ravedude = callPackage ../development/tools/rust/ravedude { };
>  
> +  ra-multiplex = callPackage ../development/tools/rust/ra-multiplex/default.nix {};

```suggestion
  ra-multiplex = callPackage ../development/tools/rust/ra-multiplex {};
```
