From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chia: fix farming with a pool
Date: Fri, 30 Jul 2021 02:29:22 +0000
Message-ID: <131824.rc679604849@nixpkgs.nixlore.dev>
In-Reply-To: <131824.rc679142016@nixpkgs.nixlore.dev>
References: <131824@nixpkgs.nixlore.dev> <131824.rc679142016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131824#discussion_r679604849
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia/default.nix b/pkgs/applications/blockchains/chia/default.nix
> @@ -12,7 +12,8 @@ python3Packages.buildPythonApplication rec {
>      owner = "Chia-Network";
>      repo = "chia-blockchain";
>      rev = version;
> -    sha256 = "sha256-yS0/Fy2dj8VIbwv2J9sehP0VN0f/YDxu1k9WkaeEz8M=";
> +    fetchSubmodules = true;

just use `cacert` i think

if not than then `perlPackages.MozillaCA`
Description `Mozilla's CA cert bundle in PEM format`
