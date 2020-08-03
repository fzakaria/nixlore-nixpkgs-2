From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zigbee2mqtt: 1.14.1 -> 1.14.2
Date: Mon, 03 Aug 2020 22:03:24 +0000
Message-ID: <94583.rc464685832@nixpkgs.nixlore.dev>
In-Reply-To: <94583.rc464504464@nixpkgs.nixlore.dev>
References: <94583@nixpkgs.nixlore.dev> <94583.rc464504464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94583#discussion_r464685832
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zigbee2mqtt/default.nix b/pkgs/servers/zigbee2mqtt/default.nix
> @@ -1,9 +1,9 @@
> -{ pkgs, stdenv, system, dataDir ? "/opt/zigbee2mqtt/data" }:
> +{ pkgs, stdenv, system, dataDir ? "/opt/zigbee2mqtt/data", nixosTests }:

Thanks for the explanation.
