From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_idris2:_0.3.0_=E2=86=92_0.4.0?=
Date: Wed, 23 Jun 2021 21:57:49 +0000
Message-ID: <127948.rc657488869@nixpkgs.nixlore.dev>
In-Reply-To: <127948.rc657485974@nixpkgs.nixlore.dev>
References: <127948@nixpkgs.nixlore.dev> <127948.rc657485974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127948#discussion_r657488869
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -1,22 +1,29 @@
> [...]
> -    sha256 = "0sa2lpb7n6xqfknwld9rzm4bnb6qcd0ja1n63cnc5v8wdzr8q7kh";
> +    sha256 = "105jybjf5s0k6003qzfxchzsfcpsxip180bh3mdmi74d464d0h8g";
>    };
>  
>    strictDeps = true;
>    nativeBuildInputs = [ makeWrapper clang chez ];
> -  buildInputs = [ chez ];
> +  buildInputs = [ gmp ];

It is a build dependency of idris2 as of v0.4.0. I could add that to the commit message.
