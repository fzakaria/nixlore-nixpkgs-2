From: "pabloaul" <pabloaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec-bin: vulkan renderer dependency
Date: Mon, 20 Nov 2023 22:04:24 +0000
Message-ID: <222396.rc1399808363@nixpkgs.nixlore.dev>
In-Reply-To: <222396.patch.bf9b01b302c1@nixpkgs.nixlore.dev>
References: <222396@nixpkgs.nixlore.dev> <222396.patch.bf9b01b302c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222396#discussion_r1399808363
X-GitHub-Login: pabloaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/parsec/bin.nix b/pkgs/applications/misc/parsec/bin.nix
> @@ -20,6 +20,8 @@
>  , libpng
>  , libjpeg8
>  , curl
> +, vulkan-loader
> +, zenity

```suggestion
, gnome
```
