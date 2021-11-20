From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: add a warning for underscores in hostname
Date: Sat, 20 Nov 2021 15:59:47 +0000
Message-ID: <146709.rc753688117@nixpkgs.nixlore.dev>
In-Reply-To: <146709.rc753681038@nixpkgs.nixlore.dev>
References: <146709@nixpkgs.nixlore.dev> <146709.rc753681038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146709#discussion_r753688117
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -417,7 +417,11 @@ in
>          network node hostname (uname --nodename) the option
>          boot.kernel.sysctl."kernel.hostname" can be used as a workaround (but
>          the 64 character limit still applies).
> +
> +        WARNING: Do not use underscores(_).

Yes, not sure how that relates to my comment though.

I'm referring to the description/documentation (not the implementation):
> This means that the hostname must start with a letter or digit,
        end with a letter or digit, and have as interior characters only
        letters, digits, and hyphen.
