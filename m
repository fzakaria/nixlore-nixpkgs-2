From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.myfitnesspal: fix build
Date: Mon, 26 Oct 2020 13:40:11 +0000
Message-ID: <101760.rc511966468@nixpkgs.nixlore.dev>
In-Reply-To: <101760.rc511944116@nixpkgs.nixlore.dev>
References: <101760@nixpkgs.nixlore.dev> <101760.rc511944116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101760#discussion_r511966468
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/myfitnesspal/default.nix b/pkgs/development/python-modules/myfitnesspal/default.nix
> @@ -1,6 +1,6 @@
>  { lib, fetchPypi, buildPythonPackage
> -, blessed, keyring, keyrings-alt, lxml, measurement, python-dateutil, requests, six
> -, mock, nose }:
> +, blessed, keyring, keyrings-alt, lxml, measurement, python-dateutil, requests, six, rich
> +, pytest, mock, nose }:

I've seen it done both ways, sorted by usage and sorted alphabetically. Both are fine from what I've read.
