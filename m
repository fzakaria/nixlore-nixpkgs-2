From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/soju: add admin socket option and sojuctl wrapper
Date: Thu, 04 Apr 2024 06:27:27 +0000
Message-ID: <258520.rc1550998989@nixpkgs.nixlore.dev>
In-Reply-To: <258520.rc1541579510@nixpkgs.nixlore.dev>
References: <258520@nixpkgs.nixlore.dev> <258520.rc1541579510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258520#discussion_r1550998989
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
> @@ -66,6 +69,14 @@ in
>        description = lib.mdDoc "Whether to enable message logging.";
>      };
>  
> +    adminSocket.enable = mkOption {

I'm not sure how to do that, because we have `default = true` here.
