From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: make state directory configurable
Date: Mon, 27 Sep 2021 19:47:07 +0000
Message-ID: <139645.rc716993557@nixpkgs.nixlore.dev>
In-Reply-To: <139645.patch.12ac8877bd7d@nixpkgs.nixlore.dev>
References: <139645@nixpkgs.nixlore.dev> <139645.patch.12ac8877bd7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139645#discussion_r716993557
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -57,6 +57,14 @@ in {
>        '';
>      };
>  
> +    stateDir = mkOption {

How is this directory created? See https://github.com/NixOS/nixpkgs/blob/fd8a7fd07da0f3fc0e27575891f45c2f88e5dd44/nixos/modules/services/misc/gitolite.nix#L165-L177 as an example.
