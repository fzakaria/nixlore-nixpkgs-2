From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: 2020.03 -> 2020.07
Date: Thu, 03 Sep 2020 19:58:40 +0000
Message-ID: <94579.rc483220839@nixpkgs.nixlore.dev>
In-Reply-To: <94579.patch.48b902dcd788@nixpkgs.nixlore.dev>
References: <94579@nixpkgs.nixlore.dev> <94579.patch.48b902dcd788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94579#discussion_r483220839
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meshlab/default.nix b/pkgs/applications/graphics/meshlab/default.nix
> @@ -17,7 +17,7 @@
>  
>  mkDerivation rec {
>    pname = "meshlab";
> -  version = "2020.03";
> +  version = "2020.07";

Hold on - you've changed the `version`, but you haven't changed anything about the `fetchFromGitHub` call below. So it's still building the old code.
