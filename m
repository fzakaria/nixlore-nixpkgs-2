From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ckb-next: fix audio by adding libpulseaudio
Date: Tue, 26 Oct 2021 20:50:53 +0000
Message-ID: <143023.rc736908957@nixpkgs.nixlore.dev>
In-Reply-To: <143023.patch.ea305ea01f87@nixpkgs.nixlore.dev>
References: <143023@nixpkgs.nixlore.dev> <143023.patch.ea305ea01f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143023#discussion_r736908957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ckb-next/default.nix b/pkgs/tools/misc/ckb-next/default.nix
> @@ -1,5 +1,6 @@
>  { lib, mkDerivation, fetchFromGitHub, substituteAll, udev
> -, pkg-config, qtbase, cmake, zlib, kmod, libXdmcp, qttools, qtx11extras, libdbusmenu }:
> +, pkg-config, qtbase, cmake, zlib, kmod, libXdmcp, qttools, qtx11extras, libdbusmenu
> +, enableLibpulseaudio ? true, libpulseaudio ? null }:

```suggestion
, enableLibpulseaudio ? stdenv.Linux, libpulseaudio }:
```
