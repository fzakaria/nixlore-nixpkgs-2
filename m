From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Zammad
Date: Wed, 02 Feb 2022 03:52:50 +0000
Message-ID: <157693.rc797247303@nixpkgs.nixlore.dev>
In-Reply-To: <157693.rc796979978@nixpkgs.nixlore.dev>
References: <157693@nixpkgs.nixlore.dev> <157693.rc796979978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157693#discussion_r797247303
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -0,0 +1,217 @@
> [...]
> +      };
> +    };
> +
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    networking.firewall.allowedTCPPorts = [

s/openPorts/openFirewall/
