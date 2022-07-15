From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ballerina: init at 2201.1.0
Date: Fri, 15 Jul 2022 14:31:44 +0000
Message-ID: <181319.rc922225471@nixpkgs.nixlore.dev>
In-Reply-To: <181319.rc920282921@nixpkgs.nixlore.dev>
References: <181319@nixpkgs.nixlore.dev> <181319.rc920282921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181319#discussion_r922225471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ballerina/default.nix b/pkgs/development/compilers/ballerina/default.nix
> @@ -0,0 +1,48 @@
> +{ ballerina, lib, writeText, runCommand, makeWrapper, fetchzip, stdenv, jdk11 }:
> +let

Maybe append it to version?
