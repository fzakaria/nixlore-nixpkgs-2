From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiio: fix cross compilation
Date: Sat, 08 Apr 2023 19:16:05 +0000
Message-ID: <224926.rc1161147775@nixpkgs.nixlore.dev>
In-Reply-To: <224926.rc1160418229@nixpkgs.nixlore.dev>
References: <224926@nixpkgs.nixlore.dev> <224926.rc1160418229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224926#discussion_r1161147775
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiio/default.nix b/pkgs/development/libraries/libiio/default.nix
> @@ -37,6 +38,7 @@ stdenv.mkDerivation rec {
>      flex
>      bison
>      pkg-config
> +    python
>    ];
>  
>    buildInputs = [

diffed and yep it can be
