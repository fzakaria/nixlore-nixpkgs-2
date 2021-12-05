From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zigbee2mqtt: 1.16.2 -> 1.22.1
Date: Sun, 05 Dec 2021 18:56:05 +0000
Message-ID: <148752.rc762601291@nixpkgs.nixlore.dev>
In-Reply-To: <148752.patch.f277b0945ea9@nixpkgs.nixlore.dev>
References: <148752@nixpkgs.nixlore.dev> <148752.patch.f277b0945ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148752#discussion_r762601291
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zigbee2mqtt/default.nix b/pkgs/servers/zigbee2mqtt/default.nix
> @@ -1,22 +1,24 @@
> -{ pkgs, stdenv, dataDir ? "/opt/zigbee2mqtt/data", nixosTests }:
> +{ pkgs, stdenv, nixosTests }:
>  let
>    package = (import ./node.nix { inherit pkgs; inherit (stdenv.hostPlatform) system; }).package;
>  in
>  package.override rec {
> -  # don't upgrade! Newer versions cause stack overflows and fail trunk-combined
> -  # see https://github.com/NixOS/nixpkgs/pull/118400

> 1.1M	/nix/store/7nfnhncviphpls8yxix5d2xi2swa9hyi-zigbee2mqtt-1.22.1.drv

down from 4.5M
