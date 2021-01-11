From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openboardview: Init at 8.0
Date: Mon, 11 Jan 2021 06:19:51 +0000
Message-ID: <108999.rc554782022@nixpkgs.nixlore.dev>
In-Reply-To: <108999.patch.491339a6f64d@nixpkgs.nixlore.dev>
References: <108999@nixpkgs.nixlore.dev> <108999.patch.491339a6f64d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108999#discussion_r554782022
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openboardviewer/default.nix b/pkgs/applications/science/electronics/openboardviewer/default.nix
> @@ -0,0 +1,62 @@
> +{ stdenv, fetchurl, fetchFromGitHub, pkgs }:

```suggestion
{ stdenv, lib, fetchurl, fetchFromGitHub, cmake, gnumake, pkg-config, zlib }:
```
And so on
