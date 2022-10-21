From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ligo: 0.47.0 -> 0.53.0
Date: Fri, 21 Oct 2022 10:26:52 +0000
Message-ID: <195344.rc1001630672@nixpkgs.nixlore.dev>
In-Reply-To: <195344.rc1001598503@nixpkgs.nixlore.dev>
References: <195344@nixpkgs.nixlore.dev> <195344.rc1001598503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195344#discussion_r1001630672
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8338,6 +8338,7 @@ with pkgs;
>  
>    ligo = callPackage ../development/compilers/ligo {
>      coq = coq_8_14;
> +    ocamlPackages = ocaml-ng.ocamlPackages_4_14;

I guess 4.14 is the standard so I can just remove that, good point!
