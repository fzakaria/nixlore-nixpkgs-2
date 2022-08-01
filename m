From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: remove gtk2 null override
Date: Mon, 01 Aug 2022 20:24:36 +0000
Message-ID: <183812.rc934884362@nixpkgs.nixlore.dev>
In-Reply-To: <183812.patch.4f2dd9e0ab47@nixpkgs.nixlore.dev>
References: <183812@nixpkgs.nixlore.dev> <183812.patch.4f2dd9e0ab47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183812#discussion_r934884362
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/computing/slurm/default.nix b/pkgs/servers/computing/slurm/default.nix
> @@ -9,6 +9,7 @@
>  , http-parser
>  # enable internal X11 support via libssh2
>  , enableX11 ? true
> +, enableGtk ? false, gtk2

```suggestion
, enableGtk2 ? false, gtk2
```
