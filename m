From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update/fix several python packages
Date: Tue, 22 Aug 2023 09:25:17 +0000
Message-ID: <250349.rc1301338011@nixpkgs.nixlore.dev>
In-Reply-To: <250349.rc1300129997@nixpkgs.nixlore.dev>
References: <250349@nixpkgs.nixlore.dev> <250349.rc1300129997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250349#discussion_r1301338011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim/default.nix b/pkgs/applications/video/manim/default.nix
> @@ -69,14 +69,14 @@ let
> [...]
> -  version = "0.16.0.post0";
> +  version = "0.17.3";
>    disabled = python3.pythonOlder "3.8";
>  
>    src = fetchFromGitHub {
>      owner  = "ManimCommunity";
> -    repo = pname;
> +    repo = "manim";

That is still correct but it is probably not required to change this in existing packages.
