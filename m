From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svd2rust: 0.14.0 -> 0.17.0
Date: Fri, 30 Apr 2021 02:12:52 +0000
Message-ID: <121102.rc623539271@nixpkgs.nixlore.dev>
In-Reply-To: <121102.rc623527349@nixpkgs.nixlore.dev>
References: <121102@nixpkgs.nixlore.dev> <121102.rc623527349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121102#discussion_r623539271
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/svd2rust/default.nix b/pkgs/development/tools/rust/svd2rust/default.nix
> @@ -4,17 +4,17 @@ with rustPlatform;
> [...]
>    };
>    cargoPatches = [ ./cargo-lock.patch ];
>  
> -  cargoSha256 = "0n0xc8b982ra007l6gygssf1n60gfc2rphwyi7n95dbys1chciyg";
> +  cargoSha256 = "15js131shsqc2f42ixpp9rhmqp08cy03m4fx5l0vp1y6ikhqrqz4";
>  
>    # doc tests fail due to missing dependency
>    doCheck = false;

Re-enabled tests, seems to work fine. Not sure about maintainership though, I don't use it *that* frequently.
