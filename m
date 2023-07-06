From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Split nixos/nix-daemon.nix
Date: Thu, 06 Jul 2023 21:09:51 +0000
Message-ID: <241690.rc1254922365@nixpkgs.nixlore.dev>
In-Reply-To: <241690.patch.12cb2b0b4034@nixpkgs.nixlore.dev>
References: <241690@nixpkgs.nixlore.dev> <241690.patch.12cb2b0b4034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241690#discussion_r1254922365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -2,6 +2,7 @@
>    ./config/appstream.nix
>    ./config/console.nix
>    ./config/debug-info.nix
> +  ./config/flakes.nix

```suggestion
  ./config/nix-flakes.nix
```
all other things include nix so we might as well
