From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: add extraSettings option
Date: Wed, 19 Apr 2023 13:38:28 +0000
Message-ID: <227054.rc1171359563@nixpkgs.nixlore.dev>
In-Reply-To: <227054.patch.cc6f4a8fd2f2@nixpkgs.nixlore.dev>
References: <227054@nixpkgs.nixlore.dev> <227054.patch.cc6f4a8fd2f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227054#discussion_r1171359563
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -202,6 +202,21 @@ in
> [...]
> +        default = {};
> +        description = lib.mdDoc ''
> +          Extra default configuration for all jails (i.e.: [DEFAULT]). See
> +          <https://github.com/fail2ban/fail2ban/blob/master/config/jail.conf> for an overview.
> +        '';
> +        example = literalExpression ''
> +          {
> +            bantime = "1h";

This parameter is already in new PR, it is better to specify another as an example.
