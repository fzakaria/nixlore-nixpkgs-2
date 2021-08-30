From: "stackshadow" <stackshadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: init code-server-module
Date: Mon, 30 Aug 2021 15:56:55 +0000
Message-ID: <135601.rc698608728@nixpkgs.nixlore.dev>
In-Reply-To: <135601.rc698036718@nixpkgs.nixlore.dev>
References: <135601@nixpkgs.nixlore.dev> <135601.rc698036718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135601#discussion_r698608728
X-GitHub-Login: stackshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/code-server.nix b/nixos/modules/services/web-apps/code-server.nix
> @@ -0,0 +1,109 @@
> [...]
> +      };
> +
> +    };
> +  };
> +
> +  ###### implementation
> +  config = mkIf config.services.code-server.enable {
> +    systemd.services.code-server = let

Ah damn, it was from previous tests
