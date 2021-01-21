From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mage: 1.10.0 -> 1.11.0
Date: Thu, 21 Jan 2021 17:58:06 +0000
Message-ID: <110090.rc562085365@nixpkgs.nixlore.dev>
In-Reply-To: <110090.patch.34af06e1e688@nixpkgs.nixlore.dev>
References: <110090@nixpkgs.nixlore.dev> <110090.patch.34af06e1e688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110090#discussion_r562085365
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/mage/default.nix b/pkgs/development/tools/build-managers/mage/default.nix
> @@ -2,16 +2,16 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "0c77xgz2bz4j9sh9v7f49iqyamc4lvvldcmn6v50hk98s9193gbf";
> +    sha256 = "sha256-ghOk44VcQUAAYm9NCLsgYdky1KEpwOeChBNrgUKjnC8=";
>    };
>  
> -  vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
> +  vendorSha256 = null;

@ryantm nice! I didn't know your bot is able to set to null now :clap:
