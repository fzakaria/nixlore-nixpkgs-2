From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klipper: init at 0.8.0
Date: Thu, 08 Oct 2020 07:33:23 +0000
Message-ID: <98917.rc501506392@nixpkgs.nixlore.dev>
In-Reply-To: <98917.patch.97eadef0c38c@nixpkgs.nixlore.dev>
References: <98917@nixpkgs.nixlore.dev> <98917.patch.97eadef0c38c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98917#discussion_r501506392
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -0,0 +1,59 @@
> [...]
> +      octoprintIntegration = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Allows Octoprint to control Klipper.";
> +      };
> +
> +      settings = mkOption {
> +        type = format.type;

Is this the right type here? Can't recall from the top of my head.
