From: "kaldonir" <kaldonir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pam: Allow backing the MOTD with a file
Date: Tue, 13 Dec 2022 16:24:58 +0000
Message-ID: <200720.rc1047399991@nixpkgs.nixlore.dev>
In-Reply-To: <200720.rc1047360330@nixpkgs.nixlore.dev>
References: <200720@nixpkgs.nixlore.dev> <200720.rc1047360330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200720#discussion_r1047399991
X-GitHub-Login: kaldonir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1199,12 +1201,27 @@ in
>        description = lib.mdDoc "Message of the day shown to users when they log in.";
>      };
>  
> +    users.motdFile = mkOption
> +    {

I'll just run nixpkgs-fmt on this file, but this will result in a bigger commit (+712 -686).
