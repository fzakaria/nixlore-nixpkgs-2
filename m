From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiltfive: init at 1.3.2
Date: Mon, 12 Jun 2023 09:24:54 +0000
Message-ID: <236695.rc1226358596@nixpkgs.nixlore.dev>
In-Reply-To: <236695.rc1225991867@nixpkgs.nixlore.dev>
References: <236695@nixpkgs.nixlore.dev> <236695.rc1225991867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236695#discussion_r1226358596
X-GitHub-Login: q3k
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

There's two packages: tiltfive-control-panel and tiltfive-service. Any preferences for option names?
