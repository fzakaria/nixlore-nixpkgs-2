From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rq: fix compilation by disabling '-Werror'
Date: Mon, 10 May 2021 23:20:45 +0000
Message-ID: <121536.rc629742978@nixpkgs.nixlore.dev>
In-Reply-To: <121536.rc629730071@nixpkgs.nixlore.dev>
References: <121536@nixpkgs.nixlore.dev> <121536.rc629730071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121536#discussion_r629742978
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rq/default.nix b/pkgs/development/tools/rq/default.nix
> @@ -11,6 +11,20 @@ rustPlatform.buildRustPackage rec {
>      sha256 = "0km9d751jr6c5qy4af6ks7nv3xfn13iqi03wq59a1c73rnf0zinp";
>    };
>  
> +  # This patch is required to prevent build errors with rust edition 2021.

rust edition refers to language spec, which is seperate, but related
