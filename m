From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.33.3 -> 1.34.0
Date: Thu, 25 May 2023 13:51:59 +0000
Message-ID: <233989.rc1205554926@nixpkgs.nixlore.dev>
In-Reply-To: <233989.patch.bf12e00bac0a@nixpkgs.nixlore.dev>
References: <233989@nixpkgs.nixlore.dev> <233989.patch.bf12e00bac0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233989#discussion_r1205554926
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -12,23 +13,18 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "denoland";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-E1Usmj4f3jvzllKIrItzOIe4kf0DRQWwobVGuN291Ys=";
> +    hash = "sha256-B9YzJsnbohzQQQj2Ec1szh/aY2zoYFOoEXTShwOzMlE=";
>    };
>    cargoHash = "sha256-8L9UrFQTpwG2Gw4V72NvqdqQicG0HPRdmNJPhkWqj4s=";

```suggestion
  cargoHash = "sha256-rwN7pEb6bDLb7YrcfuWC9Y0m7b+50AeLKMKx7WLKYT8=";
```
