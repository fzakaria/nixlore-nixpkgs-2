From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.diskcache: 5.1.0 -> 5.2.1, python3Packages.pandas: 1.2.2 -> 1.2.3
Date: Fri, 05 Mar 2021 17:28:44 +0000
Message-ID: <114473.rc588501182@nixpkgs.nixlore.dev>
In-Reply-To: <114473.rc586398471@nixpkgs.nixlore.dev>
References: <114473@nixpkgs.nixlore.dev> <114473.rc586398471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114473#discussion_r588501182
X-GitHub-Login: fabaff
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

Patch removed
