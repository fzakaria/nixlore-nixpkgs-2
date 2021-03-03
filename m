From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.diskcache: 5.1.0 -> 5.2.1, python3Packages.pandas: 1.2.2 -> 1.2.3
Date: Wed, 03 Mar 2021 13:03:33 +0000
Message-ID: <114473.rc586398471@nixpkgs.nixlore.dev>
In-Reply-To: <114473.patch.7274dc66d1a3@nixpkgs.nixlore.dev>
References: <114473@nixpkgs.nixlore.dev> <114473.patch.7274dc66d1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114473#discussion_r586398471
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -8,37 +9,43 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "06vhk75hmzgv1sfbjzgnsw9x10h7y6bd6s6z7d6lfnn7wcgc83zi";
> +    sha256 = "sha256-FO2EtGPpuEyP+TCKebBL9ZGuMSKjdu4PYsaKG9kXp3M=";
>    };
>    # See https://github.com/scipy/scipy/issues/13585 and https://github.com/pandas-dev/pandas/pull/40020
>    patches = [ ./fix-tests.patch ];

This patch can then be dropped, since the fix was backported to 1.2.x.

https://github.com/pandas-dev/pandas/commit/b14ffd8e17cabf445fb7709d6518639e9791a1bf
