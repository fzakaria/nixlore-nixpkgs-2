From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Sat, 08 Jan 2022 18:24:51 +0000
Message-ID: <153665.rc780696494@nixpkgs.nixlore.dev>
In-Reply-To: <153665.patch.ea93ecb476d6@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev> <153665.patch.ea93ecb476d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#discussion_r780696494
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/parallels-guest.nix b/nixos/modules/virtualisation/parallels-guest.nix
> @@ -45,34 +47,36 @@ in
> [...]
> +          Driver          "prlmouse"
>          EndSection
>        '';
> +
> +      screenSection = ''
> +        Option "NoMTRR"
> +      '';
>      };

All of these lines should be deleted: prlmouse and prlvideo no longer exist.
