From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sat, 14 Aug 2021 17:30:53 +0000
Message-ID: <133984.rc688972137@nixpkgs.nixlore.dev>
In-Reply-To: <133984.patch.42da4f78d8b6@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.patch.42da4f78d8b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r688972137
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -94,105 +133,985 @@ in
> [...]
> +            default = "${cfg.python}/bin/hgsrht-hook-changegroup";
> +            defaultText = "\${cfg.python}/bin/hgsrht-hook-changegroup";
> +          };
> +          repos = mkOption {
> +            description = ''
> +              Path to mercurial repositories on disk.
> +              If changing the default, you must ensure that
> +              the hgsrht's user as read and write access to it.

> the hgsrht's user **has** read and write access to it.
