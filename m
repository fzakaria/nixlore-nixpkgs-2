From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_idris2:_0.3.0_=E2=86=92_0.4.0?=
Date: Thu, 24 Jun 2021 13:07:02 +0000
Message-ID: <127948.rc657930255@nixpkgs.nixlore.dev>
In-Reply-To: <127948.rc657806807@nixpkgs.nixlore.dev>
References: <127948@nixpkgs.nixlore.dev> <127948.rc657806807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127948#discussion_r657930255
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -1,22 +1,29 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "0sa2lpb7n6xqfknwld9rzm4bnb6qcd0ja1n63cnc5v8wdzr8q7kh";
> +    sha256 = "105jybjf5s0k6003qzfxchzsfcpsxip180bh3mdmi74d464d0h8g";
>    };
>  
>    strictDeps = true;
>    nativeBuildInputs = [ makeWrapper clang chez ];
> -  buildInputs = [ chez ];

I did test it and buildInputs is not a runtime dependency that would be `propagatedBuildInputs`
