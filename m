From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: Add `waylandSupport` option
Date: Mon, 15 Aug 2022 08:31:52 +0000
Message-ID: <180287.rc945523836@nixpkgs.nixlore.dev>
In-Reply-To: <180287.rc914259755@nixpkgs.nixlore.dev>
References: <180287@nixpkgs.nixlore.dev> <180287.rc914259755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180287#discussion_r945523836
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -4,9 +4,15 @@
> [...]
> +  waylandSupport
>  }:
>  
> +let
> +  glfw-wayland = glfw.override {
> +    waylandSupport = true;
> +  };
> +in

Thanks, this seems to be exactly what I was looking for.
