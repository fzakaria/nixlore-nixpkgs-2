From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: make /etc/netgroup by default
Date: Fri, 08 Jan 2021 03:43:28 +0000
Message-ID: <108726.rc553724751@nixpkgs.nixlore.dev>
In-Reply-To: <108726.rc553654567@nixpkgs.nixlore.dev>
References: <108726@nixpkgs.nixlore.dev> <108726.rc553654567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108726#discussion_r553724751
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -193,6 +193,10 @@ in
>            cat ${escapeShellArgs cfg.hostFiles} > $out
>          '';
>  
> +        # /etc/netgroup: Network-wide groups.
> +        netgroup.text = ''

It makes sense, I will do so. Thank you for reviewing!
