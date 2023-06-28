From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdlauncher: init at 1.1.30
Date: Wed, 28 Jun 2023 00:01:15 +0000
Message-ID: <240023.rc1244499806@nixpkgs.nixlore.dev>
In-Reply-To: <240023.rc1244376061@nixpkgs.nixlore.dev>
References: <240023@nixpkgs.nixlore.dev> <240023.rc1244376061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240023#discussion_r1244499806
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gdlauncher/default.nix b/pkgs/games/gdlauncher/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +let
> +  pname = "gdlauncher";
> +  version = "1.1.30";
> +  name = "${pname}-${version}";
> +  src = pkgs.fetchurl {
> +    url = "https://github.com/gorilla-devs/GDLauncher/releases/download/v${version}/GDLauncher-linux-setup.AppImage";
> +    hash = "sha256-4cXT3exhoMAK6gW3Cpx1L7cm9Xm0FK912gGcRyLYPwM=";
> +  };

I need fetchurl to get the appimage from the release.
