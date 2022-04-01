From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Fri, 01 Apr 2022 10:05:31 +0000
Message-ID: <164943.rc840431861@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc839573980@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc839573980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r840431861
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -0,0 +1,376 @@
> [...]
> +            default = null;
> +          };
> +        };
> +      });
> +    };
> +
> +    emergencyHashedPassword = mkOption {
> +      type = types.str;

Not just viable, but better than what I was philosophizing about :)

The lack of tagged unions makes me uneasy sometimes, but whatever.

:+1:
