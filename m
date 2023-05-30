From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre: 6.17.0 -> 6.19.1
Date: Tue, 30 May 2023 16:18:24 +0000
Message-ID: <235002.rc1210522058@nixpkgs.nixlore.dev>
In-Reply-To: <235002.rc1210416665@nixpkgs.nixlore.dev>
References: <235002@nixpkgs.nixlore.dev> <235002.rc1210416665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235002#discussion_r1210522058
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/podofo/0.10.x.nix b/pkgs/development/libraries/podofo/0.10.x.nix
> @@ -0,0 +1,66 @@
> [...]
> +    libxml2
> +    lua5
> +    openssl
> +    zlib
> +  ];
> +
> +  cmakeFlags = [
> +    "-DPODOFO_BUILD_STATIC=OFF"

Thank you for catching this issue. I suppose that change should be made in the [original package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/podofo/default.nix) as well.
