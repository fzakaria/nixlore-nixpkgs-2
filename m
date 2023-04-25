From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Tue, 25 Apr 2023 11:30:21 +0000
Message-ID: <227401.rc1176380627@nixpkgs.nixlore.dev>
In-Reply-To: <227401.rc1176367696@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev> <227401.rc1176367696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#discussion_r1176380627
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -215,6 +214,39 @@ in {
>          '';
>        };
>  
> +      tls = {
> +        loader = mkOption {
> +          type = types.enum [ "file" "off" ];

I would like to stick with only implementing `file` loader in this PR since it will be the only one I'm going to use
