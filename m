From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-histdb: init at unstable-2022-01-18
Date: Sun, 17 Sep 2023 08:51:57 +0000
Message-ID: <254662.rc1328064883@nixpkgs.nixlore.dev>
In-Reply-To: <254662.rc1327957102@nixpkgs.nixlore.dev>
References: <254662@nixpkgs.nixlore.dev> <254662.rc1327957102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254662#discussion_r1328064883
X-GitHub-Login: luochen1990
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

I'm not sure,  I used to add `buildInputs = [ pkgs.zsh ];`,  but considering nobody will use this package without zsh, so, this seems not make sense...
