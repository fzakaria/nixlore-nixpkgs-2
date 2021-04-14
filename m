From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coqPackages update
Date: Wed, 14 Apr 2021 08:17:09 +0000
Message-ID: <118134.rc613036107@nixpkgs.nixlore.dev>
In-Reply-To: <118134.patch.31dfd3e1aefe@nixpkgs.nixlore.dev>
References: <118134@nixpkgs.nixlore.dev> <118134.patch.31dfd3e1aefe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118134#discussion_r613036107
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/equations/default.nix b/pkgs/development/coq-modules/equations/default.nix
> @@ -36,6 +37,8 @@ with lib; mkCoqDerivation {
>      release."1.2.3+coq8.12".version   = "1.2.3";
>      release."1.2.3+coq8.12".rev       = "v1.2.3-8.12";
>      release."1.2.3+coq8.12".sha256    = "1y0jkvzyz5ssv5vby41p1i8zs7nsdc8g3pzyq73ih9jz8h252643";
> +    release."1.2.4+coq8.13".rev       = "v1.2.4-8.13";
> +    release."1.2.4+coq8.13".sha256    = "0i014lshsdflzw6h0qxra9d2f0q82vffxv2f29awbb9ad0p4rq4q";

You should also set the `rev` and `sha256` for versions other versions of Coq.
