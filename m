From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiltfive: init at 1.3.2
Date: Wed, 14 Jun 2023 01:44:04 +0000
Message-ID: <236695.rc1228877339@nixpkgs.nixlore.dev>
In-Reply-To: <236695.rc1225991867@nixpkgs.nixlore.dev>
References: <236695@nixpkgs.nixlore.dev> <236695.rc1225991867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236695#discussion_r1228877339
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/tiltfive.nix b/nixos/modules/hardware/tiltfive.nix
> @@ -0,0 +1,93 @@
> [...]
> +    };
> +
> +    users.groups = mkIf (cfg.user == "tiltfive") {
> +      tiltfive = {};
> +    };
> +
> +    environment.systemPackages = [
> +      pkgs.tiltfive-control-panel

Are both necessary? If yes, forget this.
