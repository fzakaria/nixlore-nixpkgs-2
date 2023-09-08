From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gradio: 3.20.1 -> 3.43.1
Date: Fri, 08 Sep 2023 14:55:18 +0000
Message-ID: <254041.rc1319978696@nixpkgs.nixlore.dev>
In-Reply-To: <254041.patch.a69b110dfb17@nixpkgs.nixlore.dev>
References: <254041@nixpkgs.nixlore.dev> <254041.patch.a69b110dfb17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254041#discussion_r1319978696
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -79,55 +78,52 @@ buildPythonPackage rec {
>    ];
>  
>    propagatedBuildInputs = [
> -    setuptools # needs pkg_resources
> +    setuptools # needed for 'pkg_resources'

should we keep dependency order the same as in the requirement.txt , just to make it easier to spot updates ?
https://github.com/gradio-app/gradio/blob/main/requirements.txt
