From: "ni4" <ni4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnp: 0.15.1 -> 0.15.2
Date: Fri, 13 Aug 2021 11:39:44 +0000
Message-ID: <133366.rc688448397@nixpkgs.nixlore.dev>
In-Reply-To: <133366.rc685973646@nixpkgs.nixlore.dev>
References: <133366@nixpkgs.nixlore.dev> <133366.rc685973646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133366#discussion_r688448397
X-GitHub-Login: ni4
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

Issue with git is fixed via https://github.com/rnpgp/cmake-versioning/pull/7 (and will land RNP repository soon as well).
