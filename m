From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doh-proxy-rust: init at 0.3.8
Date: Fri, 02 Apr 2021 19:38:57 +0000
Message-ID: <91318.rc606389273@nixpkgs.nixlore.dev>
In-Reply-To: <91318.patch.20481bd027e3@nixpkgs.nixlore.dev>
References: <91318@nixpkgs.nixlore.dev> <91318.patch.20481bd027e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91318#discussion_r606389273
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/doh-proxy-rust.nix b/nixos/modules/services/networking/doh-proxy-rust.nix
> @@ -0,0 +1,69 @@
> [...]
> +      '';
> +    };
> +
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    users.users.doh-proxy-rust = {

Maybe you just want to use `DynamicUser` instead.
