From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octavePackages.symbolic: unstable-2021-10-16 -> 3.0.1
Date: Thu, 22 Sep 2022 23:40:09 +0000
Message-ID: <192239.rc978167091@nixpkgs.nixlore.dev>
In-Reply-To: <192239.rc978132581@nixpkgs.nixlore.dev>
References: <192239@nixpkgs.nixlore.dev> <192239.rc978132581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192239#discussion_r978167091
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/symbolic/default.nix b/pkgs/development/octave-modules/symbolic/default.nix
> @@ -1,27 +1,26 @@
> [...]
> -  # https://github.com/cbm755/octsympy/issues/1023 has been resolved, however
> -  # a new release has not been made
>    src = fetchFromGitHub {
>      owner = "cbm755";
>      repo = "octsympy";
> -    rev = "5b58530f4ada78c759829ae703a0e5d9832c32d4";
> -    sha256 = "sha256-n6P1Swjl4RfgxfLY0ZuN3pcL8PcoknA6yxbnw96OZ2k=";
> +    rev = version;

The `rev` field does need the `v` at the front of the version. The release tag is `v3.0.1` upstream.
