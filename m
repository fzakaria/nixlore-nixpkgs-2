From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.347 -> 0.360
Date: Thu, 09 Jun 2022 23:17:53 +0000
Message-ID: <176802.rc894032000@nixpkgs.nixlore.dev>
In-Reply-To: <176802.rc891837932@nixpkgs.nixlore.dev>
References: <176802@nixpkgs.nixlore.dev> <176802.rc891837932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176802#discussion_r894032000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hwdata/default.nix b/pkgs/os-specific/linux/hwdata/default.nix
> @@ -2,24 +2,26 @@
> [...]
>    configureFlags = [ "--datadir=${placeholder "out"}/share" ];
>  
>    doCheck = false; # this does build machine-specific checks (e.g. enumerates PCI bus)
>  
>    outputHashMode = "recursive";
>    outputHashAlgo = "sha256";
> -  outputHash = "0haaczd6pi9q2vdlvbwn7100sb87zsy64z94xhpbmlari4vzjmz0";
> +  outputHash = "sha256-gkgnHy1XwP87qpQiAm31AIAkxgGm5JYxMBr60kvd+gE=";

Dropped the algorithm instead. Also dropping sha- from SRI hashes shouldn't be done because then we can't convert the key to hash.
