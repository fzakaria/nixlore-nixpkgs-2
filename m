From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Tue, 25 Apr 2023 10:19:07 +0000
Message-ID: <227401.rc1176310794@nixpkgs.nixlore.dev>
In-Reply-To: <227401.rc1175100073@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev> <227401.rc1175100073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#discussion_r1176310794
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -35,6 +33,7 @@ let
>        }
>        optional_step file /etc/maddy/aliases
>      }
> +

I would like to add this for better code formatting
