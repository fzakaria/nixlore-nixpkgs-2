From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/docker: add daemon.settings option
Date: Wed, 13 Oct 2021 20:25:23 +0000
Message-ID: <141549.rc728420604@nixpkgs.nixlore.dev>
In-Reply-To: <141549.rc728400214@nixpkgs.nixlore.dev>
References: <141549@nixpkgs.nixlore.dev> <141549.rc728400214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141549#discussion_r728420604
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -52,6 +53,20 @@ in
>            '';
>        };
>  
> +    daemonConfig =

I started with `daemon.config`. Didn't fit with the rest of the attributes of Docker, but I like your suggestion better. Will do :+1:
