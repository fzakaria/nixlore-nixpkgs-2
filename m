From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klipper: init at 0.8.0
Date: Sun, 27 Sep 2020 07:31:23 +0000
Message-ID: <98917.rc495540760@nixpkgs.nixlore.dev>
In-Reply-To: <98917.rc495538508@nixpkgs.nixlore.dev>
References: <98917@nixpkgs.nixlore.dev> <98917.rc495538508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98917#discussion_r495540760
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +      logDir = mkOption {
> +        type = types.path;
> +        default = "/var/log/klipper";
> +        description = "Log directory of the daemon.";
> +      };
> +
> +      extraConfig = mkOption {

I tried to convert it to this format. Please check :)
