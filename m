From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seeks: remove, upstream unmaintained
Date: Mon, 22 Jun 2020 05:01:45 +0000
Message-ID: <91256.rc443317956@nixpkgs.nixlore.dev>
In-Reply-To: <91256.patch.2e0542ebacb2@nixpkgs.nixlore.dev>
References: <91256@nixpkgs.nixlore.dev> <91256.patch.2e0542ebacb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91256#discussion_r443317956
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -713,7 +713,6 @@
>    ./services/networking/rxe.nix
>    ./services/networking/sabnzbd.nix
>    ./services/networking/searx.nix
> -  ./services/networking/seeks.nix

You need to use `mkRemovedOptionModule` `nixos/modules/rename.nix`
