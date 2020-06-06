From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 2.8.0 -> 2.8.1
Date: Sat, 06 Jun 2020 21:04:24 +0000
Message-ID: <89696.rc436300509@nixpkgs.nixlore.dev>
In-Reply-To: <89696.rc436299512@nixpkgs.nixlore.dev>
References: <89696@nixpkgs.nixlore.dev> <89696.rc436299512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89696#discussion_r436300509
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildbot/default.nix b/pkgs/development/python-modules/buildbot/default.nix
> @@ -25,15 +25,15 @@ let
>  
>    package = buildPythonPackage rec {
>      pname = "buildbot";
> -    version = "2.8.0";
> +    version = "2.8.1";
>  
> -    # tests fail with the 2.8.0 sdist, so fetchFromGitHub instead
> +    # tests fail with the 2.8.1 sdist, so fetchFromGitHub instead

cc https://github.com/ryantm/nixpkgs-update/issues/85
