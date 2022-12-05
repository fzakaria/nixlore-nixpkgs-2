From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: 0.0.6.2 -> 0.0.8
Date: Mon, 05 Dec 2022 21:04:01 +0000
Message-ID: <203979.rc1040093564@nixpkgs.nixlore.dev>
In-Reply-To: <203979.patch.ebbe399267dd@nixpkgs.nixlore.dev>
References: <203979@nixpkgs.nixlore.dev> <203979.patch.ebbe399267dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203979#discussion_r1040093564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -186,7 +186,7 @@ with pkgs;
>    } ../build-support/setup-hooks/auto-patchelf.sh;
>  
>    appflowy = callPackage ../applications/office/appflowy {
> -    openssl = openssl_1_1;
> +    openssl = openssl_3;

Then we might as well remove this
