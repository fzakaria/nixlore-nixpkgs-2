From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule/vend: use upstream instead of fork
Date: Sun, 16 Aug 2020 22:39:43 +0000
Message-ID: <95487.rc471167630@nixpkgs.nixlore.dev>
In-Reply-To: <95487.patch.7624e09d2646@nixpkgs.nixlore.dev>
References: <95487@nixpkgs.nixlore.dev> <95487.patch.7624e09d2646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95487#discussion_r471167630
X-GitHub-Login: zowoq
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

@Mic92 I'll add myself here, should I add you as well?
