From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Tue, 25 Apr 2023 12:16:48 +0000
Message-ID: <227401.rc1176427593@nixpkgs.nixlore.dev>
In-Reply-To: <227401.rc1176367696@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev> <227401.rc1176367696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#discussion_r1176427593
X-GitHub-Login: e1mo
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

Okay. And if the `security.acme` will ever see the light of day (I try to refrain myself from doing it for now, because I kinda should study for my A-Levels instead of doing that ;D) we would also have support for a wild variety of DNS Challenge providers.
