From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] transformers: 4.33.2 -> 4.34.0
Date: Thu, 05 Oct 2023 22:52:58 +0000
Message-ID: <259248.rc1348079932@nixpkgs.nixlore.dev>
In-Reply-To: <259248.rc1348050991@nixpkgs.nixlore.dev>
References: <259248@nixpkgs.nixlore.dev> <259248.rc1348050991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259248#discussion_r1348079932
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -60,21 +60,18 @@ let
> [...]
> -    rev = "python-v${version}";
> -    hash = "sha256-QZG5jmr3vbyQs4mVBjwVDR31O66dUM+p39R0htJ1umk=";
> +    rev = "v${version}";
> +    hash = "sha256-zCpKNMzIdQ0lLWdn4cENtBEMTA7+fg+N6wQGvio9llE=";
>    };
>  
> -  postPatch = ''
> -    ln -s ${./Cargo.lock} Cargo.lock

Missed this, thank you.
If you can just change the commit descriptions then, we wait for ofborg confirmation and this should be good to go.
