From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pam: Allow backing the MOTD with a file
Date: Tue, 13 Dec 2022 15:59:57 +0000
Message-ID: <200720.rc1047360330@nixpkgs.nixlore.dev>
In-Reply-To: <200720.patch.192ae663cc6b@nixpkgs.nixlore.dev>
References: <200720@nixpkgs.nixlore.dev> <200720.patch.192ae663cc6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200720#discussion_r1047360330
X-GitHub-Login: RaitoBezarius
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

Could this be `mkOption {` so that it follows the convention of this file?
