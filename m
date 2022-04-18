From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 18 Apr 2022 12:39:34 +0000
Message-ID: <169116.rc852090446@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc851978408@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc851978408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r852090446
X-GitHub-Login: ElvishJerricco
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

Stage 2 just refers to the whole OS after we leave initrd, as I understand the term.
