From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/soju: add admin socket option and sojuctl wrapper
Date: Sun, 07 Apr 2024 16:45:06 +0000
Message-ID: <258520.rc1555008692@nixpkgs.nixlore.dev>
In-Reply-To: <258520.rc1541579510@nixpkgs.nixlore.dev>
References: <258520@nixpkgs.nixlore.dev> <258520.rc1541579510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258520#discussion_r1555008692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
> @@ -66,6 +69,14 @@ in
>        description = lib.mdDoc "Whether to enable message logging.";
>      };
>  
> +    adminSocket.enable = mkOption {

 oh, yeah, we could add that but then we don't save much.
