From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Package.mergedb: init at 0.1.1
Date: Tue, 05 Apr 2022 20:40:06 +0000
Message-ID: <167236.rc843243648@nixpkgs.nixlore.dev>
In-Reply-To: <167236@nixpkgs.nixlore.dev>
References: <167236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167236#discussion_r843243648
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7419,6 +7419,8 @@ with pkgs;
>  
>    memtester = callPackage ../tools/system/memtester { };
>  
> +  mergedb = python3Packages.callPackage ../development/python-modules/mergedb { };

`mergedb` is a Python module and should be added to `python-packages.nix` instead of `all-packages.nix`.
