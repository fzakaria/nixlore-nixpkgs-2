From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-histdb: init at unstable-2022-01-18
Date: Sat, 16 Sep 2023 12:47:27 +0000
Message-ID: <254662.rc1327957102@nixpkgs.nixlore.dev>
In-Reply-To: <254662.patch.05231ef93ffb@nixpkgs.nixlore.dev>
References: <254662@nixpkgs.nixlore.dev> <254662.patch.05231ef93ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254662#discussion_r1327957102
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-histdb/package.nix b/pkgs/by-name/zs/zsh-histdb/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "larkery";
> +    repo = "zsh-histdb";
> +    rev = "30797f0c50c31c8d8de32386970c5d480e5ab35d";
> +    hash = "sha256-PQIFF8kz+baqmZWiSr+wc4EleZ/KD8Y+lxW2NT35/bg=";
> +  };
> +
> +  installPhase = ''

> You will need sqlite3 and the usual coreutils commands installed on your PATH

Shall we wrap/fixup the scripts?
