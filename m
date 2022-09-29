From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-configurator: init at 2022-08-22
Date: Thu, 29 Sep 2022 07:53:50 +0000
Message-ID: <193372.rc983186520@nixpkgs.nixlore.dev>
In-Reply-To: <193372.rc982904197@nixpkgs.nixlore.dev>
References: <193372@nixpkgs.nixlore.dev> <193372.rc982904197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193372#discussion_r983186520
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreboot-configurator/default.nix b/pkgs/tools/misc/coreboot-configurator/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, fetchFromGitHub, inkscape, meson, ninja, pkg-config, libyamlcpp, nvramtool, qt5 }:

Yes, it's used to generate some icons:

https://github.com/StarLabsLtd/coreboot-configurator/blob/37c93e7e101a20f85be309904177b9404875cfd8/src/resources/meson.build#L22-L43
