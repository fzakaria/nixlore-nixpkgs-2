From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-grpc-web: init at 1.2.1
Date: Fri, 30 Jul 2021 18:57:09 +0000
Message-ID: <132095.rc680158057@nixpkgs.nixlore.dev>
In-Reply-To: <132095.patch.970b2d4c1052@nixpkgs.nixlore.dev>
References: <132095@nixpkgs.nixlore.dev> <132095.patch.970b2d4c1052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132095#discussion_r680158057
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-grpc-web/default.nix b/pkgs/development/tools/protoc-gen-grpc-web/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      name = "add-prefix";
> +      url = "https://patch-diff.githubusercontent.com/raw/grpc/grpc-web/pull/1107.patch";
> +      sha256 = "sha256-RNrg/ltdu9whAdfBrObiKvL8ebv22SkT/9HspHL940U=";
> +    })
> +  ];
> +
> +  postPatch = ''
> +    cd ./javascript/net/grpc/web/

Is there a better way to change dir or to have `fetchFromGithub` only keep the `./javascript/net/grpc/web/` subdir?
