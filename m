From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lua-packages: fix eval failure when cross-compiling
Date: Wed, 13 Jul 2022 15:39:29 +0000
Message-ID: <181302.rc920230788@nixpkgs.nixlore.dev>
In-Reply-To: <181302.patch.4a53aba96852@nixpkgs.nixlore.dev>
References: <181302@nixpkgs.nixlore.dev> <181302.patch.4a53aba96852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181302#discussion_r920230788
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
> @@ -43,7 +45,7 @@ stdenv.mkDerivation rec {
>      fi
>    '';
>  
> -  nativeBuildInputs = [ makeWrapper installShellFiles ];

splicing isn't working correctly for `lua` :/
