From: "GKasparov" <GKasparov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] picom-next: init at vNext
Date: Thu, 04 Nov 2021 23:55:55 +0000
Message-ID: <142171.rc743304111@nixpkgs.nixlore.dev>
In-Reply-To: <142171.rc743302328@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev> <142171.rc743302328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171#discussion_r743304111
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/picom/picom-next.nix b/pkgs/applications/window-managers/picom/picom-next.nix
> @@ -0,0 +1,13 @@
> +{ picom, lib, fetchFromGitHub }:
> +
> +picom.overrideAttrs (oldAttrs: rec {
> +  pname = "picom-next";
> +  version = "unstable-2021-11-01";

Sorry im in a different timezone so i got the date wrong
