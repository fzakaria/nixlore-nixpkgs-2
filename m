From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-move-transition: init at 2.0.2
Date: Thu, 19 Nov 2020 21:03:29 +0000
Message-ID: <104104.rc527196682@nixpkgs.nixlore.dev>
In-Reply-To: <104104.rc527183806@nixpkgs.nixlore.dev>
References: <104104@nixpkgs.nixlore.dev> <104104.rc527183806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104104#discussion_r527196682
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/obs-move-transition.nix b/pkgs/applications/video/obs-studio/obs-move-transition.nix
> @@ -0,0 +1,66 @@
> [...]
> +, fetchurl
> +, cmake
> +, obs-studio
> +}:
> +
> +let
> +  findlibobs = fetchurl {
> +    url = "https://raw.githubusercontent.com/obsproject/obs-studio/master/cmake/external/FindLibobs.cmake";

I went with the first suggestion because I am not familiar with the second one.
