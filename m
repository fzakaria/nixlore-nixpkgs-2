From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] focuswriter: 1.7.6 -> 1.8.5
Date: Tue, 05 Sep 2023 23:40:14 +0000
Message-ID: <253111.rc1316520804@nixpkgs.nixlore.dev>
In-Reply-To: <253111.rc1316457878@nixpkgs.nixlore.dev>
References: <253111@nixpkgs.nixlore.dev> <253111.rc1316457878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253111#discussion_r1316520804
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/focuswriter/default.nix b/pkgs/applications/editors/focuswriter/default.nix
> @@ -1,24 +1,37 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-6wvTlC/NCCcN2jpwqtoOsCln3ViY/vj7NpMsbYHBGiI=";
>    };
>  
> -  nativeBuildInputs = [ pkg-config qmake qttools ];
> -  buildInputs = [ hunspell qtbase qtmultimedia ];
> +  nativeBuildInputs = [ pkg-config cmake qttools ];
> +  buildInputs = [ hunspell qtbase qtmultimedia qt5compat ];

added qtwayland to `buildInputs` in https://github.com/NixOS/nixpkgs/pull/253111/commits/1f95a84bdaff12b56bcb653c9251dba6206c8f70
