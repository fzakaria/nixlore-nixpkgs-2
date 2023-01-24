From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Tue, 24 Jan 2023 15:14:47 +0000
Message-ID: <209192.rc1085471215@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1085357751@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1085357751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1085471215
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -0,0 +1,231 @@
> [...]
> +    };
> +  };
> +  config = mkIf cfg.enable {
> +
> +    # expose cockpit-bridge system-wide
> +    environment.systemPackages = [ cfg.package ];
> +
> +    # allow cockpit to find it's plugins

Fixed
