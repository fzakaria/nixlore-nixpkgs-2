From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onionshare: 2.3.3 -> 2.4
Date: Wed, 29 Sep 2021 07:11:12 +0000
Message-ID: <139606.rc718215789@nixpkgs.nixlore.dev>
In-Reply-To: <139606.rc717950820@nixpkgs.nixlore.dev>
References: <139606@nixpkgs.nixlore.dev> <139606.rc717950820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139606#discussion_r718215789
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/onionshare/stem.nix b/pkgs/applications/networking/onionshare/stem.nix
> @@ -0,0 +1,34 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, python, mock }:
> +
> +buildPythonPackage rec {

I thought it wouldn't work, but actually it does so there you go.
