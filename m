From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] activitywatch: init at 0.12.1
Date: Fri, 07 Apr 2023 21:06:57 +0000
Message-ID: <214085.rc1160964626@nixpkgs.nixlore.dev>
In-Reply-To: <214085.patch.cc19650a9f5b@nixpkgs.nixlore.dev>
References: <214085@nixpkgs.nixlore.dev> <214085.patch.cc19650a9f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214085#discussion_r1160964626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/activitywatch/default.nix b/pkgs/applications/misc/activitywatch/default.nix
> @@ -0,0 +1,49 @@
> +{ config, lib, stdenv, fetchzip, qt6, wrapGAppsNoGuiHook, glib-networking, autoPatchelfHook }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ActivityWatch";
> +  version = "0.12.1";
> +  meta = with lib; {

meta goes to the end of the file
