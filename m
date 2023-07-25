From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallust: refactor src fetching
Date: Tue, 25 Jul 2023 08:35:10 +0000
Message-ID: <245248.rc1273194541@nixpkgs.nixlore.dev>
In-Reply-To: <245248.rc1272938885@nixpkgs.nixlore.dev>
References: <245248@nixpkgs.nixlore.dev> <245248.rc1272938885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245248#discussion_r1273194541
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wallust/default.nix b/pkgs/applications/misc/wallust/default.nix
> @@ -1,23 +1,24 @@
> [...]
>    };
>  
>    cargoSha256 = "sha256-jDs4KeVN3P+4/T1cW4KDxoY79jE3GXiwzxLrR2HybWw=";
>  
> -  meta = with lib; {
> +  meta = with lib; let
> +    repoUrl = "https://codeberg.org/explosion-mental/wallust";
> +  in {

Dropped the let cause.
