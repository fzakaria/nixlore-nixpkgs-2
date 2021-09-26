From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libqmi: 1.28.8 -> 1.30.2, modemmanager: 1.16.10 -> 1.18.2
Date: Sun, 26 Sep 2021 23:13:12 +0000
Message-ID: <137233.rc716277169@nixpkgs.nixlore.dev>
In-Reply-To: <137233.rc716269649@nixpkgs.nixlore.dev>
References: <137233@nixpkgs.nixlore.dev> <137233.rc716269649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137233#discussion_r716277169
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -505,7 +505,7 @@ in {
>      # TODO: keep an eye on modem-manager releases as this will eventually be added to the upstream unit
>      systemd.services.ModemManager.serviceConfig.ExecStart = [
>        ""
> -      "${pkgs.modemmanager}/sbin/ModemManager --filter-policy=STRICT"

Oh yeah, no point in overriding things anymore. I'll fix that up.
