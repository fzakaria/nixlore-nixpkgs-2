From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesomebump: 5.1 -> 5.1.1
Date: Fri, 25 Sep 2020 11:08:47 +0000
Message-ID: <91040.rc494915464@nixpkgs.nixlore.dev>
In-Reply-To: <91040.rc492124019@nixpkgs.nixlore.dev>
References: <91040@nixpkgs.nixlore.dev> <91040.rc492124019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91040#discussion_r494915464
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/awesomebump/default.nix b/pkgs/applications/graphics/awesomebump/default.nix
> @@ -2,12 +2,12 @@
>  
>  
>  let
> -  version = "5.1";
> +  version = "5.1.1";
>  
>    src = fetchgit {
>      url = "https://github.com/kmkolasinski/AwesomeBump.git";

It seem to fail. I'm sure that something related to submodule (if I'm okay, fetchfromgithub fetch the tarball directly from github, but those tarball doesn't have submodule embedded).
