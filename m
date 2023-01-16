From: "WhiteBlackGoose" <WhiteBlackGoose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litemdview: init at 0.0.32
Date: Mon, 16 Jan 2023 05:14:56 +0000
Message-ID: <209770.rc1070846960@nixpkgs.nixlore.dev>
In-Reply-To: <209770.rc1070779460@nixpkgs.nixlore.dev>
References: <209770@nixpkgs.nixlore.dev> <209770.rc1070779460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209770#discussion_r1070846960
X-GitHub-Login: WhiteBlackGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/litemdview/default.nix b/pkgs/applications/graphics/litemdview/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  nativeBuildInputs = [
> +    autoconf
> +    automake
> +    pkg-config
> +    libtool
> +  ];
> +
> +  preConfigure = "./bootstrap";

Done, thanks!
