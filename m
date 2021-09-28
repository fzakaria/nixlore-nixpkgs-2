From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onionshare: 2.3.3 -> 2.4
Date: Tue, 28 Sep 2021 20:46:12 +0000
Message-ID: <139606.rc717950820@nixpkgs.nixlore.dev>
In-Reply-To: <139606@nixpkgs.nixlore.dev>
References: <139606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139606#discussion_r717950820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/onionshare/stem.nix b/pkgs/applications/networking/onionshare/stem.nix
> @@ -0,0 +1,34 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, python, mock }:
> +
> +buildPythonPackage rec {

Shouldn't this be under pythonPackages?
