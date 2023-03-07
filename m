From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Tue, 07 Mar 2023 19:46:44 +0000
Message-ID: <180469.rc1128477790@nixpkgs.nixlore.dev>
In-Reply-To: <180469.rc1128461605@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.rc1128461605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1128477790
X-GitHub-Login: 06kellyjac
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

Ah this was for when I didnt have documentation and the vm tests were failing to build the docs.
This was caused by myself enabling the docs so I could serve them in my simple http service but I replaced that with a hello file instead.

Ill remove this
