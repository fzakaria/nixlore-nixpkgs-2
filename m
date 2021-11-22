From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] adds numerous keepass plugins
Date: Mon, 22 Nov 2021 14:14:16 +0000
Message-ID: <145536.rc754316914@nixpkgs.nixlore.dev>
In-Reply-To: <145536.patch.0e0b0835865c@nixpkgs.nixlore.dev>
References: <145536@nixpkgs.nixlore.dev> <145536.patch.0e0b0835865c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145536#discussion_r754316914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepass-plugins/qrcodeview/default.nix b/pkgs/applications/misc/keepass-plugins/qrcodeview/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, stdenv, buildEnv, fetchurl, mono }:
> +
> +let
> +  pname = "keepass-qrcodeview";
> +  version = "1.0.4";
> +
> +  drv = stdenv.mkDerivation {
> +    inherit pname version;

```suggestion
  drv = stdenv.mkDerivation {
    pname = "keepass-qrcodeview";
    version = "1.0.4";
```
