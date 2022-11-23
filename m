From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_p11: fix by pinning libp11 to openssl_1_1 as well
Date: Wed, 23 Nov 2022 09:48:10 +0000
Message-ID: <202345.rc1030224738@nixpkgs.nixlore.dev>
In-Reply-To: <202345.rc1029319733@nixpkgs.nixlore.dev>
References: <202345@nixpkgs.nixlore.dev> <202345.rc1029319733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202345#discussion_r1030224738
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25621,6 +25623,7 @@ with pkgs;
>    pam_mysql = callPackage ../os-specific/linux/pam_mysql { };
>  
>    pam_p11 = callPackage ../os-specific/linux/pam_p11 {
> +    # needs to match libp11

@JohnAZoidberg @c0bw3b
