From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 06 Jan 2021 12:49:12 +0000
Message-ID: <108562.rc552576460@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.76bcbfce4673@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.76bcbfce4673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r552576460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/general/default.nix b/pkgs/development/octave-modules/general/default.nix
> @@ -0,0 +1,28 @@
> +{ buildOctaveLibrary
> +, stdenv
> +, fetchurl
> +, pkgconfig

```suggestion
, pkg-config
```
