From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: init at v2.0.0
Date: Sun, 24 Apr 2022 14:26:01 +0000
Message-ID: <170077.rc857134630@nixpkgs.nixlore.dev>
In-Reply-To: <170077.rc857116758@nixpkgs.nixlore.dev>
References: <170077@nixpkgs.nixlore.dev> <170077.rc857116758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170077#discussion_r857134630
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
> @@ -0,0 +1,62 @@
> +{ stdenv, fetchurl, writeShellScript, lib, installShellFiles, curl, jq, common-updater-scripts }:
> +
> +let
> +  pname = "fastly";
> +  version = "v2.0.0";

fixed :)
