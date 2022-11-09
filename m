From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udpreplay: init at 1.0.0
Date: Wed, 09 Nov 2022 09:26:07 +0000
Message-ID: <199467.rc1017678016@nixpkgs.nixlore.dev>
In-Reply-To: <199467.rc1017147845@nixpkgs.nixlore.dev>
References: <199467@nixpkgs.nixlore.dev> <199467.rc1017147845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199467#discussion_r1017678016
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/udpreplay/default.nix b/pkgs/tools/networking/udpreplay/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, cmake, libpcap, fetchgit, lib }:
> +stdenv.mkDerivation rec {
> +  name = "updreplay";

Good catch! Thank you.
