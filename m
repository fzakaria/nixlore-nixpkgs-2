From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: 0.0.6.2 -> 0.0.8
Date: Tue, 06 Dec 2022 07:50:06 +0000
Message-ID: <203979.rc1040608088@nixpkgs.nixlore.dev>
In-Reply-To: <203979.rc1040093564@nixpkgs.nixlore.dev>
References: <203979@nixpkgs.nixlore.dev> <203979.rc1040093564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203979#discussion_r1040608088
X-GitHub-Login: DarkOnion0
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

For sure :sweat_smile:
