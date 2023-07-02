From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: enable building on Darwin and aarch64-linux
Date: Sun, 02 Jul 2023 04:26:41 +0000
Message-ID: <194544.rc1249193581@nixpkgs.nixlore.dev>
In-Reply-To: <194544.rc1001660343@nixpkgs.nixlore.dev>
References: <194544@nixpkgs.nixlore.dev> <194544.rc1001660343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194544#discussion_r1249193581
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -127,7 +141,7 @@ in stdenv.mkDerivation rec {
>      '';
>      license = licenses.agpl3Plus;
>      homepage = "https://joinpeertube.org/";
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];

I kept the platforms listing the individual architectures and OSes as I noticed that `platforms.unix` seems to be even broader (including BSD, SunOS, etc.).
