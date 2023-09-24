From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Soju: various refactors
Date: Sun, 24 Sep 2023 11:24:10 +0000
Message-ID: <256974.rc1335164683@nixpkgs.nixlore.dev>
In-Reply-To: <256974.rc1335139929@nixpkgs.nixlore.dev>
References: <256974@nixpkgs.nixlore.dev> <256974.rc1335139929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256974#discussion_r1335164683
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/soju/default.nix b/pkgs/applications/networking/soju/default.nix
> @@ -18,13 +18,6 @@ buildGoModule rec {
> [...]
>  
> -  subPackages = [
> -    "cmd/soju"
> -    "cmd/sojuctl"
> -    "contrib/migrate-db"
> -    "contrib/znc-import"
> -  ];
> -

Please add `cmd/sojudb` and `contrib/migrate-logs` here instead of deleting this attribute.
