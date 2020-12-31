From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hidapi: fix cross build
Date: Thu, 31 Dec 2020 08:35:10 +0000
Message-ID: <108025.rc550428899@nixpkgs.nixlore.dev>
In-Reply-To: <108025.patch.289fddc64c9b@nixpkgs.nixlore.dev>
References: <108025@nixpkgs.nixlore.dev> <108025.patch.289fddc64c9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108025#discussion_r550428899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hidapi/default.nix b/pkgs/development/libraries/hidapi/default.nix
> @@ -1,5 +1,7 @@
>  { stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, udev, libusb1

```suggestion
{ stdenv, fetchFromGitHub, autoreconfHook, pkg-config, udev, libusb1
```
