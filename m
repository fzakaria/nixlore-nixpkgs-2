From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodi.packages.jellyfin: init at 0.7.1, a few fixups
Date: Sat, 20 Mar 2021 15:04:40 +0000
Message-ID: <117034.rc598121951@nixpkgs.nixlore.dev>
In-Reply-To: <117034.patch.d9b776a3a26a@nixpkgs.nixlore.dev>
References: <117034@nixpkgs.nixlore.dev> <117034.patch.d9b776a3a26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117034#discussion_r598121951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/jellyfin/default.nix b/pkgs/applications/video/kodi-packages/jellyfin/default.nix
> @@ -0,0 +1,49 @@
> +{ lib, addonDir, buildKodiAddon, fetchFromGitHub, python3, requests, dateutil, six, kodi-six, signals }:
> +let
> +  python = python3.withPackages (p: with p; [ pyyaml ]);

I think you are potentially mixing python versions/environments here.
