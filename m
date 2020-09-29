From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klipper: init at 0.8.0
Date: Tue, 29 Sep 2020 19:07:50 +0000
Message-ID: <98917.rc496973017@nixpkgs.nixlore.dev>
In-Reply-To: <98917.rc496922556@nixpkgs.nixlore.dev>
References: <98917@nixpkgs.nixlore.dev> <98917.rc496922556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98917#discussion_r496973017
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -0,0 +1,49 @@
> [...]
> +    systemd.services.klipper = {
> +      description = "Klipper 3D Printer Firmware";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        RemainAfterExit = "yes";

Leftovers from some debugging
