From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Tue, 06 Oct 2020 16:49:56 +0000
Message-ID: <93450.rc500448902@nixpkgs.nixlore.dev>
In-Reply-To: <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r500448902
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -206,83 +257,129 @@ in {
> [...]
>          createHome = true;
> -        description = "Mediatomb DLNA Server User";
> +        description = "${name} DLNA Server User";
>        };
>      };
>  
> -    networking.firewall = {
> -      allowedUDPPorts = [ 1900 cfg.port ];

@timokau existing behavior ^ ;)
