From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blop-plugins: init at 0.2.8
Date: Mon, 24 Jan 2022 15:54:25 +0000
Message-ID: <152820.rc790882176@nixpkgs.nixlore.dev>
In-Reply-To: <152820.patch.97324536200d@nixpkgs.nixlore.dev>
References: <152820@nixpkgs.nixlore.dev> <152820.patch.97324536200d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152820#discussion_r790882176
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/blop-plugins/default.nix b/pkgs/applications/audio/blop-plugins/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchurl, ladspa-sdk, ... }:

The `...` here isn't required:
```suggestion
{ lib, stdenv, fetchurl, ladspa-sdk }:
```
