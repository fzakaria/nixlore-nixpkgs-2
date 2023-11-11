From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: use python3Packages instead of python3.pkgs
Date: Sat, 11 Nov 2023 15:50:19 +0000
Message-ID: <256816.rc1390245523@nixpkgs.nixlore.dev>
In-Reply-To: <256816.patch.70aa345bec11@nixpkgs.nixlore.dev>
References: <256816@nixpkgs.nixlore.dev> <256816.patch.70aa345bec11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256816#discussion_r1390245523
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -297,13 +297,13 @@ python3.pkgs.buildPythonApplication rec {
>    };
>  
>    nativeBuildInputs = [
> -    python3.pkgs.setuptools
> -    python3.pkgs.wheel
> +    python3Packages.setuptools
> +    python3Packages.wheel

Occurred to me after the fact, but the manual should probably alsoclarify that the interpreter should be accessed through python3Packages.python in this case, opposed to taking python3 as an argument that could diverge ftom python3Packages
