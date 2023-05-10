From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia-bin: 1.8.5 -> 1.9.0
Date: Wed, 10 May 2023 12:00:31 +0000
Message-ID: <230965.rc1189802827@nixpkgs.nixlore.dev>
In-Reply-To: <230965.rc1189643852@nixpkgs.nixlore.dev>
References: <230965@nixpkgs.nixlore.dev> <230965.rc1189643852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230965#discussion_r1189802827
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/patches/1.9-bin/0001-allow-skipping-internet-required-tests.patch b/pkgs/development/compilers/julia/patches/1.9-bin/0001-allow-skipping-internet-required-tests.patch
> @@ -0,0 +1,42 @@
> [...]
> ++    "Pkg",
> ++    "download",
> ++    "TOML",
> ++]
> ++
> ++const NETWORK_REQUIRED_LIST = vcat(INTERNET_REQUIRED_LIST, ["Sockets"])
> ++
> + """

Indeed, nice catch. I just added it back.
