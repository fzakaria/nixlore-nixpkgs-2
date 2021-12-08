From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chowtapemodel: unstable-2020-12-12 -> 2.10.0
Date: Wed, 08 Dec 2021 11:37:55 +0000
Message-ID: <136762.rc764787679@nixpkgs.nixlore.dev>
In-Reply-To: <136762.rc706614492@nixpkgs.nixlore.dev>
References: <136762@nixpkgs.nixlore.dev> <136762.rc706614492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136762#discussion_r764787679
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/CHOWTapeModel/default.nix b/pkgs/applications/audio/CHOWTapeModel/default.nix
> @@ -1,62 +1,106 @@
> [...]
> +                 "-DCMAKE_NM=${gcc-unwrapped}/bin/gcc-nm" ];
> +
> +  postPatch = "cd Plugin";
> +
> +  # buildPhase = ''
> +  #   cmake -Bbuild
> +  #   cmake --build build/ --config Release
> +  # '';

Sorry for the mess; removed now.
