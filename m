From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlsort: init at 1.01
Date: Mon, 05 Oct 2020 04:48:41 +0000
Message-ID: <99606.rc499344312@nixpkgs.nixlore.dev>
In-Reply-To: <99606.patch.bc5d2cf39273@nixpkgs.nixlore.dev>
References: <99606@nixpkgs.nixlore.dev> <99606.patch.bc5d2cf39273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99606#discussion_r499344312
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2466,6 +2466,8 @@ in
>      libmaxminddb = null;
>    };
>  
> +  xmlsort = perlPackages.XMLFilterSort;

I thought aliases was meant for when stuff was deprecated - not for introducing a package into the top level.
