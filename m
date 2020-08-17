From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule/vend: use upstream instead of fork
Date: Mon, 17 Aug 2020 05:55:26 +0000
Message-ID: <95487.rc471246138@nixpkgs.nixlore.dev>
In-Reply-To: <95487.rc471167630@nixpkgs.nixlore.dev>
References: <95487@nixpkgs.nixlore.dev> <95487.rc471167630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95487#discussion_r471246138
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vend/default.nix b/pkgs/development/tools/vend/default.nix
> @@ -1,28 +1,37 @@
> [...]
>  
> -  doCheck = false;
> -
>    meta = with stdenv.lib; {
> -    homepage = "https://github.com/c00w/vend";
> +    homepage = "https://github.com/nomad-software/vend";
>      description = "A utility which vendors go code including c dependencies";
>      maintainers = with maintainers; [ c00w ];

yes.
