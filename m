From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ChowKick: init at 1.1.1
Date: Sat, 22 May 2021 20:41:26 +0000
Message-ID: <123935.rc637448574@nixpkgs.nixlore.dev>
In-Reply-To: <123935.rc637411096@nixpkgs.nixlore.dev>
References: <123935@nixpkgs.nixlore.dev> <123935.rc637411096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123935#discussion_r637448574
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ChowKick/default.nix b/pkgs/applications/audio/ChowKick/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    sqlite
> +    util-linuxMinimal
> +    webkitgtk
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_AR=${stdenv.cc.cc}/bin/gcc-ar"
> +    "-DCMAKE_RANLIB=${stdenv.cc.cc}/bin/gcc-ranlib"

I don't know.
Shall I limit the platforms to linux?
