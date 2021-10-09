From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Sat, 09 Oct 2021 20:47:03 +0000
Message-ID: <119638.rc725535050@nixpkgs.nixlore.dev>
In-Reply-To: <119638.rc719576541@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.rc719576541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r725535050
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  unpackPhase = ''
> +    tar -xzpf $src
> +  '';
> +
> +  installPhase = ''
> +    approot="$(dirname $(dirname $(find -path '*/appinfo/info.xml' | head -n 1)))"

Seems reasonable.
