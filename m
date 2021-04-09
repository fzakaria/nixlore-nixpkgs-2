From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-twirp: 7.1.1 -> 7.2.0
Date: Fri, 09 Apr 2021 20:55:40 +0000
Message-ID: <118924.rc610900193@nixpkgs.nixlore.dev>
In-Reply-To: <118924.patch.3b46cdcc6105@nixpkgs.nixlore.dev>
References: <118924@nixpkgs.nixlore.dev> <118924.patch.3b46cdcc6105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118924#discussion_r610900193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-twirp/default.nix b/pkgs/development/tools/protoc-gen-twirp/default.nix
> @@ -18,6 +18,8 @@ buildGoPackage rec {
>      "protoc-gen-twirp_python"
>    ];
>  
> +  doCheck = true;
> +

This is the default for go.
