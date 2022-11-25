From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] J: fixing init script
Date: Fri, 25 Nov 2022 19:06:48 +0000
Message-ID: <202870.rc1032653885@nixpkgs.nixlore.dev>
In-Reply-To: <202870.patch.ef7e85259026@nixpkgs.nixlore.dev>
References: <202870@nixpkgs.nixlore.dev> <202870.patch.ef7e85259026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202870#discussion_r1032653885
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/j/default.nix b/pkgs/development/interpreters/j/default.nix
> @@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
>      bc
>    ];
>  
> +  patches = [
> +    ./fix-install-path.patch
> +  ];
> +

Squash the commits into one.
