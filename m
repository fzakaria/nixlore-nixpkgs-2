From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] OpenWebRX: init, nixos/openwebrx
Date: Thu, 11 Nov 2021 12:17:51 +0000
Message-ID: <145257.rc747451617@nixpkgs.nixlore.dev>
In-Reply-To: <145257.rc746928357@nixpkgs.nixlore.dev>
References: <145257@nixpkgs.nixlore.dev> <145257.rc746928357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145257#discussion_r747451617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/openwebrx/default.nix b/pkgs/applications/radio/openwebrx/default.nix
> @@ -0,0 +1,92 @@
> +{ stdenv, lib, buildPythonPackage, buildPythonApplication, fetchFromGitHub
> +, pkg-config, cmake, setuptools
> +, rtl-sdr, soapysdr-with-plugins, csdr, direwolf
> +}:
> +
> +let
> +
> +  js8py = buildPythonPackage rec {

The package is developed by the same developer and is only used in openwebrx. I am fine with this being in a let in and extra.
