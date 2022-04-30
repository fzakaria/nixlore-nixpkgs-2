From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qFlipper: 1.0.1 -> 1.0.2
Date: Sat, 30 Apr 2022 17:23:23 +0000
Message-ID: <170951.rc862378444@nixpkgs.nixlore.dev>
In-Reply-To: <170951.patch.5808d9aeb801@nixpkgs.nixlore.dev>
References: <170951@nixpkgs.nixlore.dev> <170951.patch.5808d9aeb801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170951#discussion_r862378444
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qflipper/default.nix b/pkgs/tools/misc/qflipper/default.nix
> @@ -19,12 +19,14 @@
> [...]
> +, nix-update-script
>  }:
>  let
> -  version = "1.0.1";
> +  pname = "qFlipper";
> +  version = "1.0.2";
> +  sha256 = "sha256-CJQOEUwYPNd4x+uBINrxeYVITtYrsEFaYLHQh2l12kA=";
>    timestamp = "99999999999";

Why is this a variable and not just hardcoded in the scrip?
