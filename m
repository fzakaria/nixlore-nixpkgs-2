From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb2-server: fix cross-compilation
Date: Wed, 12 Oct 2022 19:10:24 +0000
Message-ID: <195706.rc993810174@nixpkgs.nixlore.dev>
In-Reply-To: <195706.rc993805799@nixpkgs.nixlore.dev>
References: <195706@nixpkgs.nixlore.dev> <195706.rc993805799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195706#discussion_r993810174
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
> @@ -43,6 +43,11 @@ let
>      sourceRoot = "source/libflux";
>      cargoSha256 = "sha256-+hJQFV0tWeTQDN560DzROUNpdkcZ5h2sc13akHCgqPc=";
>      nativeBuildInputs = [ llvmPackages.libclang ];
> +    postPatch = ''

Thanks, removed postPatch
