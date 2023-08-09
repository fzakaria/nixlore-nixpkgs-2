From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-contrib: switch source to new separate repo
Date: Wed, 09 Aug 2023 18:04:22 +0000
Message-ID: <247578.rc1288992831@nixpkgs.nixlore.dev>
In-Reply-To: <247578.patch.ec22277ca6b5@nixpkgs.nixlore.dev>
References: <247578@nixpkgs.nixlore.dev> <247578.patch.ec22277ca6b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247578#discussion_r1288992831
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
> @@ -14,13 +14,21 @@
>  , python3Packages
>  }:
>  
> +let
> +  version = "unstable-2023-06-30";

IMO the lack of stable releases is (almost) never good for Nixpkgs packaging (how often to update, to which commit to update, auto-updates via `@ofborg`, etc.) but I guess we don't even have to ask upstream as it probably makes little sense for such a repository.
