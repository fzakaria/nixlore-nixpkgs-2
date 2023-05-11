From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wapp: init at 1.0
Date: Thu, 11 May 2023 11:48:51 +0000
Message-ID: <231178.rc1191048635@nixpkgs.nixlore.dev>
In-Reply-To: <231178.patch.2df23a6b37c9@nixpkgs.nixlore.dev>
References: <231178@nixpkgs.nixlore.dev> <231178.patch.2df23a6b37c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231178#discussion_r1191048635
X-GitHub-Login: natsukium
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

I couldn't find the version 1.0 tag, which one is it?
