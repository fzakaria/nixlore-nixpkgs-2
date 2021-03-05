From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Fri, 05 Mar 2021 09:38:36 +0000
Message-ID: <115121.rc588158985@nixpkgs.nixlore.dev>
In-Reply-To: <115121.rc587945656@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev> <115121.rc587945656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#discussion_r588158985
X-GitHub-Login: mitchmindtree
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

They are listed under "build dependencies" in the README, but as mentioned in the comment the last few are recommended optional deps. Seeing as they're recommended I've included them for now.

On this topic, I'm not sure if these would be better split between `nativeBuildInputs` and `buildInputs`? The distinction between the two is still a bit fuzzy in my mind - I'll check the manual again.
