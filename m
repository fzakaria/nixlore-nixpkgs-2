From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Wed, 13 Oct 2021 16:59:22 +0000
Message-ID: <133431.rc728269494@nixpkgs.nixlore.dev>
In-Reply-To: <133431.rc728068367@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev> <133431.rc728068367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#discussion_r728269494
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfslicer/default.nix b/pkgs/applications/misc/pdfslicer/default.nix
> @@ -24,6 +25,10 @@ stdenv.mkDerivation rec {
>      sha256 = "0sja0ddd9c8wjjpzk2ag8q1lxpj09adgmhd7wnsylincqnj2jyls";
>    };
>  
> +  postPatch = ''
> +    cp ${catch2}/include/catch2/catch.hpp third-party/catch2/catch.hpp

https://github.com/NixOS/nixpkgs/pull/133431#discussion_r725994762
