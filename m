From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysimplegui: mark broken on darwin
Date: Thu, 11 May 2023 22:17:35 +0000
Message-ID: <231194.rc1191742826@nixpkgs.nixlore.dev>
In-Reply-To: <231194.rc1190856584@nixpkgs.nixlore.dev>
References: <231194@nixpkgs.nixlore.dev> <231194.rc1190856584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231194#discussion_r1191742826
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysimplegui/default.nix b/pkgs/development/python-modules/pysimplegui/default.nix
> @@ -30,6 +31,7 @@ buildPythonPackage rec {
>      description = "Python GUIs for Humans";
>      homepage = "https://github.com/PySimpleGUI/PySimpleGUI";
>      license = licenses.lgpl3Plus;
> +    broken = stdenv.isDarwin;

The comment you added does not really explain why. I just took a quick look at hydra where the package builds https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.pysimplegui.x86_64-darwin
