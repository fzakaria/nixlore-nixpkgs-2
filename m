From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysimplegui: mark broken on darwin
Date: Thu, 11 May 2023 22:21:22 +0000
Message-ID: <231194.rc1191744657@nixpkgs.nixlore.dev>
In-Reply-To: <231194.rc1190856584@nixpkgs.nixlore.dev>
References: <231194@nixpkgs.nixlore.dev> <231194.rc1190856584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231194#discussion_r1191744657
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysimplegui/default.nix b/pkgs/development/python-modules/pysimplegui/default.nix
> @@ -30,6 +31,7 @@ buildPythonPackage rec {
>      description = "Python GUIs for Humans";
>      homepage = "https://github.com/PySimpleGUI/PySimpleGUI";
>      license = licenses.lgpl3Plus;
> +    broken = stdenv.isDarwin;

Well, this PR started from https://zh.fail/failed/by-maintainer/lucasew.html
