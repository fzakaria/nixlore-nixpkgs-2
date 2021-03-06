From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.APScheduler: add setuptools
Date: Sat, 06 Mar 2021 20:14:31 +0000
Message-ID: <115286.rc588925752@nixpkgs.nixlore.dev>
In-Reply-To: <115286.patch.33d7a98f9a46@nixpkgs.nixlore.dev>
References: <115286@nixpkgs.nixlore.dev> <115286.patch.33d7a98f9a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115286#discussion_r588925752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/APScheduler/default.nix b/pkgs/development/python-modules/APScheduler/default.nix
> @@ -47,6 +48,7 @@ buildPythonPackage rec {
>      pytz
>      tzlocal
>      funcsigs
> +    setuptools

Please add a pythonImportsCheck to prevent breakages in the future.
