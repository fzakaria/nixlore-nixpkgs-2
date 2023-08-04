From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Fri, 04 Aug 2023 17:22:25 +0000
Message-ID: <247118.rc1284678076@nixpkgs.nixlore.dev>
In-Reply-To: <247118@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1284678076
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/netbird-dashboard/default.nix b/pkgs/servers/web-apps/netbird-dashboard/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, buildNpmPackage
> +, fetchFromGitHub
> +}:
> +
> +buildNpmPackage rec {
> +  pname = "netbird-dashboard";

How close is the dashboard the original package? Should it be a passthru derivation of `pkgs.netbird` ?

i.e. `pkgs.netbird.dashboard` ?
