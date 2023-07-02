From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] catppuccin-sddm: init unstable-2022-12-03
Date: Sun, 02 Jul 2023 00:13:21 +0000
Message-ID: <240990.rc1249023580@nixpkgs.nixlore.dev>
In-Reply-To: <240990.rc1249011355@nixpkgs.nixlore.dev>
References: <240990@nixpkgs.nixlore.dev> <240990.rc1249011355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240990#discussion_r1249023580
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/sddm/sddm-catppuccin.nix b/pkgs/applications/display-managers/sddm/sddm-catppuccin.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, lib, fetchFromGitHub, flavor ? "mocha" }:
> +stdenv.mkDerivation {
> +  pname = "sddm-catppuccin-theme";
> +  version = "0.0.0b0";
> +
> +  dontBuild = true;

this wasn't required. It must've been an artifact from another theme.
