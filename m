From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doh-proxy-rust: init at 0.3.8
Date: Wed, 07 Apr 2021 12:25:51 +0000
Message-ID: <91318.rc608604970@nixpkgs.nixlore.dev>
In-Reply-To: <91318.rc606389273@nixpkgs.nixlore.dev>
References: <91318@nixpkgs.nixlore.dev> <91318.rc606389273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91318#discussion_r608604970
X-GitHub-Login: stephank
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

This doesn't work together with `confinement`, but per the other comment, I've disabled `confinement` for now.
