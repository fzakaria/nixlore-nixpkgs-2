From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] realmd: init
Date: Fri, 15 Jul 2022 00:29:32 +0000
Message-ID: <181145.rc921711830@nixpkgs.nixlore.dev>
In-Reply-To: <181145.patch.36cdbc2ce36c@nixpkgs.nixlore.dev>
References: <181145@nixpkgs.nixlore.dev> <181145.patch.36cdbc2ce36c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181145#discussion_r921711830
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/realmd/default.nix b/pkgs/os-specific/linux/realmd/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +               next;
> +            }
> +            # if ($1 ~ "adcli") {
> +            #    print $1, "=", "$adcli}/sbin/adcli";
> +            #    next;
> +            # }
> +         };
> +         {print};' $sourceRoot/service/realmd-defaults.conf

Boi, such a huge script would be more useful if you did it a separate file and included it.
