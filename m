From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydron: unstable-2019-02-17 -> 3.0.4
Date: Tue, 12 Jan 2021 22:35:17 +0000
Message-ID: <107810.rc556141921@nixpkgs.nixlore.dev>
In-Reply-To: <107810.patch.f398566d3a29@nixpkgs.nixlore.dev>
References: <107810@nixpkgs.nixlore.dev> <107810.patch.f398566d3a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107810#discussion_r556141921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/hydron/default.nix b/pkgs/servers/hydron/default.nix
> @@ -1,22 +1,24 @@
>  { lib, stdenv, buildGoPackage, fetchFromGitHub, pkgconfig, ffmpeg-full, graphicsmagick
>  , quicktemplate, go-bindata, easyjson }:
> +{ lib, stdenv, buildGoModule, fetchFromGitHub, pkg-config, ffmpeg, graphicsmagick }:

```suggestion
{ lib, stdenv, buildGoModule, fetchFromGitHub, pkg-config, ffmpeg }:
```

graphicsmagick is no longer used.
