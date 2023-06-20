From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watershot: init at 0.1.2
Date: Tue, 20 Jun 2023 12:22:03 +0000
Message-ID: <238680.rc1235185873@nixpkgs.nixlore.dev>
In-Reply-To: <238680.patch.26e8e6a6719a@nixpkgs.nixlore.dev>
References: <238680@nixpkgs.nixlore.dev> <238680.patch.26e8e6a6719a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238680#discussion_r1235185873
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/watershot/default.nix b/pkgs/applications/misc/watershot/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, rustPlatform, fetchFromGitHub, pkg-config, wayland, libxkbcommon
> +, fontconfig, makeWrapper, grim }:
> +rustPlatform.buildRustPackage rec {

```suggestion
{ lib
, fetchFromGitHub
, fontconfig
, grim
, libxkbcommon
, makeWrapper
, pkg-config
, rustPlatform
, wayland
}:

rustPlatform.buildRustPackage rec {
```

Formatting nit
