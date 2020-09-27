From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klipper: init at 0.8.0
Date: Sun, 27 Sep 2020 07:05:23 +0000
Message-ID: <98917.rc495538508@nixpkgs.nixlore.dev>
In-Reply-To: <98917.patch.97eadef0c38c@nixpkgs.nixlore.dev>
References: <98917@nixpkgs.nixlore.dev> <98917.patch.97eadef0c38c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98917#discussion_r495538508
X-GitHub-Login: cole-h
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

I don't know if this is possible yet, but maybe have a look at https://github.com/Infinisil/rfcs/blob/config-option/rfcs/0042-config-option.md#an-example for replacing this with `settings`.
