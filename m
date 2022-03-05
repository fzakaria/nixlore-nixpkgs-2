From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafdrop: init at 3.29.0
Date: Sat, 05 Mar 2022 20:16:07 +0000
Message-ID: <162742.rc820143950@nixpkgs.nixlore.dev>
In-Reply-To: <162742.patch.d65b49ba7c1d@nixpkgs.nixlore.dev>
References: <162742@nixpkgs.nixlore.dev> <162742.patch.d65b49ba7c1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162742#discussion_r820143950
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/kafdrop/default.nix b/pkgs/development/tools/misc/kafdrop/default.nix
> @@ -0,0 +1,55 @@
> +{ stdenv, maven, fetchgit, makeWrapper, jre, lib }:
> +let
> +  version = "3.28.0";

What about the newer version 3.29.0?
