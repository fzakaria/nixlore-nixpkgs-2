From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mail-parser: remove ipaddress usage
Date: Mon, 30 May 2022 03:20:18 +0000
Message-ID: <175386.rc884390647@nixpkgs.nixlore.dev>
In-Reply-To: <175386.patch.30cc73322cdf@nixpkgs.nixlore.dev>
References: <175386@nixpkgs.nixlore.dev> <175386.patch.30cc73322cdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175386#discussion_r884390647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mail-parser/default.nix b/pkgs/development/python-modules/mail-parser/default.nix
> @@ -1,10 +1,9 @@
> -{ lib, buildPythonPackage, python, pythonOlder, glibcLocales, fetchFromGitHub, ipaddress, six, simplejson }:
> +{ lib, buildPythonPackage, python, pythonOlder, glibcLocales, fetchFromGitHub, six, simplejson }:

Missed that pythonOlder
