From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: applied rfc42 and added some additional options
Date: Sat, 06 May 2023 17:40:24 +0000
Message-ID: <226088.rc1186726024@nixpkgs.nixlore.dev>
In-Reply-To: <226088.rc1186723445@nixpkgs.nixlore.dev>
References: <226088@nixpkgs.nixlore.dev> <226088.rc1186723445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226088#discussion_r1186726024
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -7,25 +7,20 @@ let
> [...]
> -  }) cfg.devices;
> -
> -  folders = mapAttrsToList ( _: folder: {
> -    inherit (folder) path id label type;
> -    devices = map (device: { deviceId = cfg.devices.${device}.id; }) folder.devices;
> -    rescanIntervalS = folder.rescanInterval;
> -    fsWatcherEnabled = folder.watch;
> -    fsWatcherDelayS = folder.watchDelay;

ah good catch, will fix that tomorrow
