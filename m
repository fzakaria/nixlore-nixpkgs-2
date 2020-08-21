From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2: Enable --install, bugfixes
Date: Fri, 21 Aug 2020 01:57:55 +0000
Message-ID: <95776.rc474365296@nixpkgs.nixlore.dev>
In-Reply-To: <95776.patch.24d5c73aa81b@nixpkgs.nixlore.dev>
References: <95776@nixpkgs.nixlore.dev> <95776.patch.24d5c73aa81b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95776#discussion_r474365296
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -43,3 +76,4 @@ stdenv.mkDerivation rec {
>      inherit (chez.meta) platforms;
>    };
>  }
> +

Please remove the empty line.
