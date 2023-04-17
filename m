From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Updates 2022-06-01 (was: python3: 3.9 -> 3.10)
Date: Mon, 17 Apr 2023 14:58:15 +0000
Message-ID: <175805.rc1168855818@nixpkgs.nixlore.dev>
In-Reply-To: <175805.rc1168844963@nixpkgs.nixlore.dev>
References: <175805@nixpkgs.nixlore.dev> <175805.rc1168844963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175805#discussion_r1168855818
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -392,11 +395,11 @@ and adds it along with a `numpy` package to a Python environment.
> [...]
> -    my_toolz = python38.pkgs.buildPythonPackage rec {
> +    my_toolz = python39.pkgs.buildPythonPackage rec {
>        pname = "toolz";
>        version = "0.10.0";
> 
> -      src = python38.pkgs.fetchPypi {
> +      src = python39.pkgs.fetchPypi {
>          inherit pname version;

No, wasn't intentional. I apparently missed it.
