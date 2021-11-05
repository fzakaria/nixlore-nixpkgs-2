From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Fri, 05 Nov 2021 14:38:26 +0000
Message-ID: <141883.rc743717773@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r743717773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebkit.nix b/pkgs/development/libraries/qt-6/modules/qtwebkit.nix
> @@ -0,0 +1,73 @@
> +{ qtModule, stdenv, lib, fetchurl
> +, qtbase, qtdeclarative, qtlocation, qtmultimedia, qtsensors, qtwebchannel
> +, fontconfig, libwebp, libxml2, libxslt
> +, sqlite, systemd, glib, gst_all_1, cmake
> +, bison, flex, gdb, gperf, perl, pkg-config, python2, ruby

can we use python3?
