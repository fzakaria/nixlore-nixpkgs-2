From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python310Packages.dm-haiku: 0.0.6 -> 0.0.7
Date: Fri, 15 Jul 2022 19:45:30 +0000
Message-ID: <181326.rc922472024@nixpkgs.nixlore.dev>
In-Reply-To: <181326.patch.17488237b493@nixpkgs.nixlore.dev>
References: <181326@nixpkgs.nixlore.dev> <181326.patch.17488237b493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181326#discussion_r922472024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
> @@ -38,35 +38,25 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-FmfTxRLqXUHhhAZIxCRx2+phX0bmU5rIHaftBU4yBJY=";
> +    sha256 = "sha256-0S7Dj6PMSbZkEAY6ZLUpKVfe/tFxsq60TTAFj0Qhtv0=";
>    };
>  
> -  patches = [
> -    # patch in the pyarrow.Table.to_batches(max_chunksize=...) argument fix
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
