From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: init at 0.1.1
Date: Thu, 15 Apr 2021 00:26:56 +0000
Message-ID: <119285.rc613667886@nixpkgs.nixlore.dev>
In-Reply-To: <119285.rc613441628@nixpkgs.nixlore.dev>
References: <119285@nixpkgs.nixlore.dev> <119285.rc613441628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119285#discussion_r613667886
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signald/default.nix b/pkgs/applications/networking/instant-messengers/signald/default.nix
> @@ -0,0 +1,87 @@
> +{ lib, stdenv, fetchurl, fetchgit, jre, coreutils, gradle_6, git, perl
> +, makeWrapper }:
> +
> +let
> +  pname = "signald";
> +
> +  version = "0.13.1";
> +  src = fetchgit {

This package uses the .git directory sadly. I'll make a comment
