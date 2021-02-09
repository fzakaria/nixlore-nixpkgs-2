From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aseq2json: init at 2018-04-28
Date: Tue, 09 Feb 2021 08:33:08 +0000
Message-ID: <112416.rc572684782@nixpkgs.nixlore.dev>
In-Reply-To: <112416.rc572437963@nixpkgs.nixlore.dev>
References: <112416@nixpkgs.nixlore.dev> <112416.rc572437963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112416#discussion_r572684782
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/aseq2json/default.nix b/pkgs/os-specific/linux/aseq2json/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, lib, fetchFromGitHub, pkg-config, alsaLib, glib, json-glib }:
> +
> +let
> +  repository = fetchFromGitHub {

That makes it a lot cleaner, thanks!
