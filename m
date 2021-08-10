From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnp: 0.15.1 -> 0.15.2
Date: Tue, 10 Aug 2021 12:35:03 +0000
Message-ID: <133366.rc685973646@nixpkgs.nixlore.dev>
In-Reply-To: <133366.patch.06a8a45fac04@nixpkgs.nixlore.dev>
References: <133366@nixpkgs.nixlore.dev> <133366.patch.06a8a45fac04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133366#discussion_r685973646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rnp/default.nix b/pkgs/tools/security/rnp/default.nix
> @@ -34,7 +35,7 @@ stdenv.mkDerivation rec {
>      "-DDOWNLOAD_RUBYRNP=off"
>    ];
>  
> -  nativeBuildInputs = [ asciidoctor cmake gnupg gtest pkg-config python3 ];
> +  nativeBuildInputs = [ asciidoctor cmake gnupg gtest pkg-config python3 git ];

Why is git needed? We should probably patch it out and set the version numbers manually.
