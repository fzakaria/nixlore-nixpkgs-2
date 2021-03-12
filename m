From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.altair: propagate jinja2 as buildInput
Date: Fri, 12 Mar 2021 10:09:44 +0000
Message-ID: <115971.rc593056299@nixpkgs.nixlore.dev>
In-Reply-To: <115971.rc592853267@nixpkgs.nixlore.dev>
References: <115971@nixpkgs.nixlore.dev> <115971.rc592853267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115971#discussion_r593056299
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/altair/default.nix b/pkgs/development/python-modules/altair/default.nix
> @@ -33,12 +33,12 @@ buildPythonPackage rec {
> [...]
>  
>    checkInputs = [
>      glibcLocales
>      ipython
> -    jinja2
>      pytest
>      recommonmark
>      sphinx

Done.
