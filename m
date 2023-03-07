From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Tue, 07 Mar 2023 19:33:36 +0000
Message-ID: <180469.rc1128461605@nixpkgs.nixlore.dev>
In-Reply-To: <180469.patch.274100c1ef61@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.patch.274100c1ef61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1128461605
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/authelia.nix b/nixos/tests/authelia.nix
> @@ -0,0 +1,172 @@
> [...]
> +            sendAnonymousUsage = false;
> +          };
> +
> +          entryPoints.web.address = ":443";
> +        };
> +      };
> +
> +      documentation.nixos.enable = lib.mkForce false;

I wonder why this is not part of the default profile for NixOS tests?!
