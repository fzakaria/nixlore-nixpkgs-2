From: "nat-418" <nat-418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wapp: init at 1.0
Date: Thu, 11 May 2023 12:04:09 +0000
Message-ID: <231178.rc1191068460@nixpkgs.nixlore.dev>
In-Reply-To: <231178.rc1191048635@nixpkgs.nixlore.dev>
References: <231178@nixpkgs.nixlore.dev> <231178.rc1191048635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231178#discussion_r1191068460
X-GitHub-Login: nat-418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wapp/default.nix b/pkgs/development/libraries/wapp/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, fetchurl, tcl }:
> +
> +tcl.mkTclDerivation {
> +  pname = "wapp";
> +  version = "1.0";

There are no tags. I grabbed the latest revision from the Fossil trunk. The version 1.0 comes from the source code itself.
