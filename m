From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/evdevremapkeys: init
Date: Tue, 28 Jul 2020 23:27:32 +0000
Message-ID: <94100.rc461950264@nixpkgs.nixlore.dev>
In-Reply-To: <94100.rc461942480@nixpkgs.nixlore.dev>
References: <94100@nixpkgs.nixlore.dev> <94100.rc461942480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94100#discussion_r461950264
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/evdevremapkeys.nix b/nixos/modules/services/hardware/evdevremapkeys.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  config = mkIf (cfg.devices != []) {
> +
> +    systemd.services.evdevremapkeys = {
> +      description = "Remap Evdev Input";
> +      after = [ "systemd-udev-settle.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {

What do you mean?
