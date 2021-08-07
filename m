From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add module for opensnitch
Date: Sat, 07 Aug 2021 23:34:51 +0000
Message-ID: <132319.rc684689963@nixpkgs.nixlore.dev>
In-Reply-To: <132319.rc680943336@nixpkgs.nixlore.dev>
References: <132319@nixpkgs.nixlore.dev> <132319.rc680943336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132319#discussion_r684689963
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
> @@ -0,0 +1,174 @@
> [...]
> +            };
> +          }
> +        '';
> +      };
> +    };
> +  };
> +
> +  config =

Isn't this program meant to manage your system firewall? Won't nixos firewall rules collide?
