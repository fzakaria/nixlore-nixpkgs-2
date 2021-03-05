From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Fri, 05 Mar 2021 00:55:20 +0000
Message-ID: <115121.rc587945656@nixpkgs.nixlore.dev>
In-Reply-To: <115121.patch.a346a9faa487@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev> <115121.patch.a346a9faa487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#discussion_r587945656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/xjadeo/default.nix b/pkgs/tools/video/xjadeo/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "x42";
> +    repo = "xjadeo";
> +    rev = "c56548cad7b9bd358eb2c776de5ec5323f41006e";
> +    sha256 = "0cwh3zimrysyank3x1bcysdz59f8srqdca7jwv97ri3y63dlhifj";
> +  };
> +
> +  nativeBuildInputs = [

Are those packages all required to build the package or are they runtime deps?
