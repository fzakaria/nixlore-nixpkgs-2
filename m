From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] map-machine: init at unstable-2022-10-26
Date: Wed, 04 Jan 2023 18:19:49 +0000
Message-ID: <198459.rc1061765811@nixpkgs.nixlore.dev>
In-Reply-To: <198459.patch.61465bcfaf73@nixpkgs.nixlore.dev>
References: <198459@nixpkgs.nixlore.dev> <198459.patch.61465bcfaf73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198459#discussion_r1061765811
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/map-machine/default.nix b/pkgs/tools/graphics/map-machine/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, fetchFromGitHub, python3, pkgs }:
> +
> +python3.pkgs.buildPythonPackage rec {
> +  pname = "map-machine";
> +  version = "dcf3ffa00902d7812dd581c959e97d8d33f3a78d";

Please try to ping the maintainer to get a tagged release. In the mean time, the usual convention is to name the version "unstable-YYYY-MM-DD" where you set the commit date as part of the version.
