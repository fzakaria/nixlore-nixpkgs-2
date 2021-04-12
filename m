From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.regex: 2020.11.13 -> 2021.4.4
Date: Mon, 12 Apr 2021 15:28:53 +0000
Message-ID: <118522.rc611732482@nixpkgs.nixlore.dev>
In-Reply-To: <118522.patch.1d54442bc3ff@nixpkgs.nixlore.dev>
References: <118522@nixpkgs.nixlore.dev> <118522.patch.1d54442bc3ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118522#discussion_r611732482
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/regex/default.nix b/pkgs/development/python-modules/regex/default.nix
> @@ -22,10 +21,12 @@ buildPythonPackage rec {
>    # No tests in archive
>    doCheck = false;

Uh, but we do run the tests in `postCheck`. But is it disabled?
