From: "enolan" <enolan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xidlehook: new service
Date: Fri, 30 Jul 2021 23:33:03 +0000
Message-ID: <103857.rc680267002@nixpkgs.nixlore.dev>
In-Reply-To: <103857.rc661645949@nixpkgs.nixlore.dev>
References: <103857@nixpkgs.nixlore.dev> <103857.rc661645949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103857#discussion_r680267002
X-GitHub-Login: enolan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xidlehook.nix b/nixos/modules/services/x11/xidlehook.nix
> @@ -0,0 +1,145 @@
> [...]
> +            }
> +          ];
> +          description = ''
> +            List of commands to run after the screen has been idle for a given \
> +            amount of time. N.B. times are cumulative here - in the example \
> +            below the first command runs after the screen is idle for 60 \
> +            seconds and the second command runs after the screen has been idle \
> +            for 70 seconds.

Nota bene, it's a Latin abbreviation meaning "note well". I'll change it, since it's not clear to everyone.
