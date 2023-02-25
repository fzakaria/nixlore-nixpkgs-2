From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nest: fix Python & Darwin
Date: Sat, 25 Feb 2023 09:43:08 +0000
Message-ID: <217897.rc1117895673@nixpkgs.nixlore.dev>
In-Reply-To: <217897.patch.5ce4a02687e8@nixpkgs.nixlore.dev>
References: <217897@nixpkgs.nixlore.dev> <217897.patch.5ce4a02687e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217897#discussion_r1117895673
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/nest/default.nix b/pkgs/applications/science/biology/nest/default.nix
> @@ -37,24 +40,36 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    buildInputs = [
>      gsl
>      readline
>      libtool # libltdl
> +    boost
> +    findutils

Should `findutils` go to `nativeBuildInputs`?
