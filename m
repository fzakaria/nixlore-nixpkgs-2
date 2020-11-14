From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plik: init at 1.3.1
Date: Sat, 14 Nov 2020 01:46:59 +0000
Message-ID: <103705.rc523336524@nixpkgs.nixlore.dev>
In-Reply-To: <103705.patch.fc2ae7d79e31@nixpkgs.nixlore.dev>
References: <103705@nixpkgs.nixlore.dev> <103705.patch.fc2ae7d79e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103705#discussion_r523336524
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/plikd.nix b/nixos/modules/services/misc/plikd.nix
> @@ -0,0 +1,84 @@
> [...]
> +        defaultText = "pkgs.plikd";
> +        description = "The plikd package to use.";
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.plikd = {

After we merge this PR you might consider contributing this `systemd` unit to upstream. I'm sure they would benefit from your contribution.
