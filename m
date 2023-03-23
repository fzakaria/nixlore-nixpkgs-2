From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.simpleitk: init at 2.2.1
Date: Thu, 23 Mar 2023 15:54:39 +0000
Message-ID: <222582.rc1146412821@nixpkgs.nixlore.dev>
In-Reply-To: <222582.rc1146356766@nixpkgs.nixlore.dev>
References: <222582@nixpkgs.nixlore.dev> <222582.rc1146356766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222582#discussion_r1146412821
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/simpleitk/default.nix b/pkgs/development/libraries/simpleitk/default.nix
> @@ -4,12 +4,10 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  outputs = [ "out" "dev" ];
> -
>    src = fetchFromGitHub {
>      owner = "SimpleITK";
>      repo = "SimpleITK";
> -    rev = "v${version}";
> +    rev = "refs/tags/v${version}";

It looks like it's originally from this https://discourse.nixos.org/t/why-is-the-r-ryantm-bot-using-refs-tags-in-the-version/20519  And it has an entry here: https://nixos.org/manual/nixpkgs/stable/#fetchgit

Thanks for alerting me to this.
