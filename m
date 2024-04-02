From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gruppled-cursors, gruppled-lite-cursors: init at 1.0.0
Date: Tue, 02 Apr 2024 11:33:15 +0000
Message-ID: <242667.rc1547687959@nixpkgs.nixlore.dev>
In-Reply-To: <242667.rc1545772391@nixpkgs.nixlore.dev>
References: <242667@nixpkgs.nixlore.dev> <242667.rc1545772391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242667#discussion_r1547687959
X-GitHub-Login: nim65s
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

This is what I used initially, but the by-name ci was not happy with it.
Therefore I asked on https://discourse.nixos.org/t/rfc140-what-about-package-with-multiple-names/41846, and followed instructions from https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#recommendation-for-new-packages-with-multiple-versions
