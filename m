From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonixd: init at 0.14.0
Date: Sat, 09 Apr 2022 08:45:25 +0000
Message-ID: <148714.rc846602263@nixpkgs.nixlore.dev>
In-Reply-To: <148714.patch.b2116b65610d@nixpkgs.nixlore.dev>
References: <148714@nixpkgs.nixlore.dev> <148714.patch.b2116b65610d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148714#discussion_r846602263
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonixd/default.nix b/pkgs/applications/audio/sonixd/default.nix
> @@ -0,0 +1,24 @@
> +{ lib
> +, fetchurl
> +, appimageTools
> +}:
> +
> +let
> +  version = "0.8.5";

Version 0.14.0 has been released. Maybe update it while at it?
