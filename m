From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wio: 0.0.0+unstable=2021-06-01 -> 0.0.0+unstable=2021-06-27
Date: Sun, 27 Jun 2021 15:49:33 +0000
Message-ID: <128272.rc659340899@nixpkgs.nixlore.dev>
In-Reply-To: <128272.patch.572c9219ad1f@nixpkgs.nixlore.dev>
References: <128272@nixpkgs.nixlore.dev> <128272.patch.572c9219ad1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128272#discussion_r659340899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wio/default.nix b/pkgs/applications/window-managers/wio/default.nix
> @@ -20,23 +20,15 @@
> [...]
> -    sha256 = "sha256-mCggAscQ+Ej3SNwhA6QxecV1nH6Rw8RDf8yAsbadqjE=";
> +    rev = "e0b258777995055d69e61a0246a6a64985743f42";
> +    sha256 = "sha256-8H9fOnZsNjjq9XvOv68F4RRglGNluxs5/jp/h4ROLiI=";
>    };
>  
> -  patches = [
> -    # Fix the build with wlroots 0.14:
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
