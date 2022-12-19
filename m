From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: remove unused systemd package parameter
Date: Mon, 19 Dec 2022 11:54:38 +0000
Message-ID: <206849.rc1052120724@nixpkgs.nixlore.dev>
In-Reply-To: <206849.patch.3251e0faa80d@nixpkgs.nixlore.dev>
References: <206849@nixpkgs.nixlore.dev> <206849.patch.3251e0faa80d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206849#discussion_r1052120724
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/ledger-live-desktop/default.nix b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
> @@ -1,12 +1,12 @@
> -{ lib, fetchurl, appimageTools, imagemagick, systemd }:

This was no longer needed after https://github.com/NixOS/nixpkgs/pull/205193.
