From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: 0.252 -> 0.255
Date: Sat, 03 Jun 2023 04:46:48 +0000
Message-ID: <235479.rc1215214393@nixpkgs.nixlore.dev>
In-Reply-To: <235479.patch.8ed4dc5f12a4@nixpkgs.nixlore.dev>
References: <235479@nixpkgs.nixlore.dev> <235479.patch.8ed4dc5f12a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235479#discussion_r1215214393
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/mame/default.nix b/pkgs/applications/emulators/mame/default.nix
> @@ -39,14 +38,14 @@ let
>  in
>  stdenv.mkDerivation rec {

We could have switched to `finalAttrs` pattern here, maybe something to keep in mind at the next update.
