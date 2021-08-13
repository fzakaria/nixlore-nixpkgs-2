From: "ribose-jeffreylau" <ribose-jeffreylau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnp: 0.15.1 -> 0.15.2
Date: Fri, 13 Aug 2021 14:47:26 +0000
Message-ID: <133366.rc688571406@nixpkgs.nixlore.dev>
In-Reply-To: <133366.rc685973646@nixpkgs.nixlore.dev>
References: <133366@nixpkgs.nixlore.dev> <133366.rc685973646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133366#discussion_r688571406
X-GitHub-Login: ribose-jeffreylau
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

Thanks @ni4! 

Also, I've now included a patch here in the latest update for this particular RNP version so git is not needed any more.
