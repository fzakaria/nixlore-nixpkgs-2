From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 18 Apr 2022 08:42:19 +0000
Message-ID: <169116.rc851978408@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.3cb9534df649@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.3cb9534df649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r851978408
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1969,6 +1950,32 @@ in
>          };
>        };
>  
> +    })
> +  ];
> +
> +  stage2Config = mkMerge [

What is stage 2 here? I assumed stage 2 was this other bash script that we have, that invokes the real system (and we might be able to absorb everything into a systemd-powered stage 1…)
