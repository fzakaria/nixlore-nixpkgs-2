From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdsitelive: init at 0.20.0
Date: Sun, 09 Oct 2022 18:47:35 +0000
Message-ID: <191231.rc990824578@nixpkgs.nixlore.dev>
In-Reply-To: <191231.rc988457074@nixpkgs.nixlore.dev>
References: <191231@nixpkgs.nixlore.dev> <191231.rc988457074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191231#discussion_r990824578
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/birdsitelive.nix b/nixos/modules/services/web-apps/birdsitelive.nix
> @@ -0,0 +1,448 @@
> [...]
> +      };
> +    };
> +
> +    systemd.services.birdsitelive = {
> +      confinement = {
> +        enable = true;
> +        packages = with pkgs; [ dotnetCorePackages.aspnetcore_3_1 ];
> +      };

That is my intention. I also made sure that the module test runs both with and without confinement enabled.
