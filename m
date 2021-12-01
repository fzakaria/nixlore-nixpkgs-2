From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeak: 4.10.2.2614 -> 5.3-19459
Date: Wed, 01 Dec 2021 09:55:41 +0000
Message-ID: <133310.rc760023146@nixpkgs.nixlore.dev>
In-Reply-To: <133310.patch.cd738002023b@nixpkgs.nixlore.dev>
References: <133310@nixpkgs.nixlore.dev> <133310.patch.cd738002023b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133310#discussion_r760023146
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
> @@ -37,8 +197,8 @@ stdenv.mkDerivation rec {
> [...]
>      '';
> -    homepage = "http://squeakvm.org/";
> -    downloadPage = "http://squeakvm.org/unix/index.html";
> +    homepage = "https://squeakvm.org/";
> +    downloadPage = "https://squeakvm.org/unix/index.html";
>      license = with licenses; [ asl20 mit ];
>      platforms = platforms.linux;
>    };

A maintainer here would be ideal.
