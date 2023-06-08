From: "khunt-tiltfive" <khunt-tiltfive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiltfive: init at 1.3.2
Date: Thu, 08 Jun 2023 16:54:30 +0000
Message-ID: <236695.rc1223319933@nixpkgs.nixlore.dev>
In-Reply-To: <236695.patch.af9c4bb62b94@nixpkgs.nixlore.dev>
References: <236695@nixpkgs.nixlore.dev> <236695.patch.af9c4bb62b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236695#discussion_r1223319933
X-GitHub-Login: khunt-tiltfive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/tiltfive.nix b/nixos/modules/hardware/tiltfive.nix
> @@ -0,0 +1,93 @@
> [...]
> +      description = lib.mdDoc "Group under which the TiltFive driver service will run.";
> +    };
> +
> +    home = mkOption {
> +      type = types.path;
> +      default = "/var/lib/tiltfive";
> +      description = lib.mdDoc ''
> +        Directory where the Tiltfive service will store persistent data, eg.

Inconsistent capitalization of `Tiltfive` - should be `Tilt Five`
