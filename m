From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flamegraph: copy php and python files
Date: Thu, 13 Apr 2023 12:17:35 +0000
Message-ID: <225984.rc1165438957@nixpkgs.nixlore.dev>
In-Reply-To: <225984.patch.a52453b05a59@nixpkgs.nixlore.dev>
References: <225984@nixpkgs.nixlore.dev> <225984.patch.a52453b05a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225984#discussion_r1165438957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/flamegraph/default.nix b/pkgs/development/tools/flamegraph/default.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
>      runHook preInstall
>  
>      mkdir -p $out/bin
> -    for x in $src/*.pl $src/*.awk $src/dev/*.pl $src/dev/*.d; do
> +    for x in $src/*.pl $src/*.awk $src/*.py $src/*.php $src/dev/*.pl $src/dev/*.d; do

Do we need to add python and php to fix shebangs?
