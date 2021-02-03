From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] libav: mark as insecure
Date: Wed, 03 Feb 2021 14:26:23 +0000
Message-ID: <111330.rc569456410@nixpkgs.nixlore.dev>
In-Reply-To: <111330.patch.a4db89997b96@nixpkgs.nixlore.dev>
References: <111330@nixpkgs.nixlore.dev> <111330.patch.a4db89997b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111330#discussion_r569456410
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -294,6 +294,7 @@ mapAliases ({
>    kinetic-cpp-client = throw "kinetic-cpp-client has been removed from nixpkgs, as it's abandoned."; # 2020-04-28
>    kicad-with-packages3d = kicad; # added 2019-11-25
>    krename-qt5 = krename; # added 2017-02-18
> +  keyfinder = throw "keyfinder has been removed because it was broken"; # added 2021-02-01

It seems to work for someone https://github.com/NixOS/nixpkgs/issues/18475#issuecomment-771504453
