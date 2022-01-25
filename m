From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-oled: init at 0.1.4
Date: Tue, 25 Jan 2022 01:20:48 +0000
Message-ID: <156637.rc791281090@nixpkgs.nixlore.dev>
In-Reply-To: <156637.patch.2a48bde317ab@nixpkgs.nixlore.dev>
References: <156637@nixpkgs.nixlore.dev> <156637.patch.2a48bde317ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156637#discussion_r791281090
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/system76-oled/default.nix b/pkgs/os-specific/linux/system76-oled/default.nix
> @@ -0,0 +1,35 @@
> +{ rustPlatform, lib, fetchFromGitHub, pkg-config, makeWrapper, dbus, libX11
> +, libXrandr }:
> +rustPlatform.buildRustPackage rec {

```suggestion
{ lib
, rustPlatform
, lib
, fetchFromGitHub
, pkg-config
, makeWrapper
, dbus
, libX11
, libXrandr
}:

rustPlatform.buildRustPackage rec {
```
Makes the diff nicer, and for derivations with rather more arguments this is preferred
