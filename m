From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/espanso: init module
Date: Sun, 19 Jul 2020 23:15:42 +0000
Message-ID: <93483.rc456967809@nixpkgs.nixlore.dev>
In-Reply-To: <93483.patch.fa56fcb69d41@nixpkgs.nixlore.dev>
References: <93483@nixpkgs.nixlore.dev> <93483.patch.fa56fcb69d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93483#discussion_r456967809
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -0,0 +1,40 @@
> [...]
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.user.services.espanso = {
> +      enable = true;

This is implied. You can omit this.
