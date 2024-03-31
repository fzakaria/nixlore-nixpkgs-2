From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gruppled-cursors, gruppled-lite-cursors: init at 1.0.0
Date: Sun, 31 Mar 2024 18:45:29 +0000
Message-ID: <242667.rc1545772391@nixpkgs.nixlore.dev>
In-Reply-To: <242667.patch.de8b24678deb@nixpkgs.nixlore.dev>
References: <242667@nixpkgs.nixlore.dev> <242667.patch.de8b24678deb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242667#discussion_r1545772391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28992,6 +28992,23 @@ with pkgs;
> [...]
> +        theme = "gruppled_white_lite";
> +      };
> +    })
> +    gruppled-black-cursors
> +    gruppled-black-lite-cursors
> +    gruppled-white-cursors
> +    gruppled-white-lite-cursors
> +    ;

```suggestion
    gruppled-black-cursors = callPackage ../data/icons/gruppled-cursors {
      theme = "gruppled_black";
    };
    gruppled-black-lite-cursors = callPackage ../data/icons/gruppled-lite-cursors {
      theme = "gruppled_black_lite";
    };
    gruppled-white-cursors = callPackage ../data/icons/gruppled-cursors {
      theme = "gruppled_white";
    };
    gruppled-white-lite-cursors = callPackage ../data/icons/gruppled-lite-cursors {
      theme = "gruppled_white_lite";
    };
```
Isn't this just a more complicated form of this?
