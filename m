From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add podgrab package and module
Date: Wed, 14 Apr 2021 17:39:41 +0000
Message-ID: <119443.rc613448255@nixpkgs.nixlore.dev>
In-Reply-To: <119443.patch.1144486f3a33@nixpkgs.nixlore.dev>
References: <119443@nixpkgs.nixlore.dev> <119443.patch.1144486f3a33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119443#discussion_r613448255
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/podgrab/default.nix b/pkgs/servers/misc/podgrab/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, fetchFromGitHub, buildGoModule }:
> +
> +buildGoModule rec {
> +  pname = "podgrab";
> +  version = "2021-04-14"; # No official version tags

Per https://nixos.org/manual/nixpkgs/stable/#sec-package-naming, the version string should be "unstable-2021-04-14"
