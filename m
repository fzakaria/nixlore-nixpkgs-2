From: "danjujan" <danjujan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pineflash: init at 0.5.4
Date: Wed, 08 Nov 2023 20:36:25 +0000
Message-ID: <243312.rc1387172256@nixpkgs.nixlore.dev>
In-Reply-To: <243312.r1721227821@nixpkgs.nixlore.dev>
References: <243312@nixpkgs.nixlore.dev> <243312.r1721227821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243312#discussion_r1387172256
X-GitHub-Login: danjujan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pineflash/default.nix b/pkgs/tools/misc/pineflash/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    name = pname;
> +    exec = "pineflash";
> +    desktopName = "PineFlash";
> +    comment = meta.description;
> +    categories = [ "Utility" ];
> +  })];
> +
> +  cargoHash = "sha256-rwBa0rZk2wuaCHlOeq1IypHsAtzrxyJNeW1wMX9dXf4=";

```suggestion
  cargoHash = "sha256-+HX+dnv5x4+zWz/AWutvBZNLnY5dj8XttZkeN7Rt/M0=";
```
