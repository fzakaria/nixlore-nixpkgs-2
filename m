From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokio-console: 0.1.7 -> 0.1.9
Date: Mon, 14 Aug 2023 11:28:36 +0000
Message-ID: <248948.rc1293343946@nixpkgs.nixlore.dev>
In-Reply-To: <248948.rc1292869871@nixpkgs.nixlore.dev>
References: <248948@nixpkgs.nixlore.dev> <248948.rc1292869871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248948#discussion_r1293343946
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tokio-console/default.nix b/pkgs/development/tools/tokio-console/default.nix
> @@ -6,19 +6,21 @@
> [...]
>      repo = "console";
>      rev = "tokio-console-v${version}";
> -    sha256 = "sha256-yTNLKpBkzzN0X73CjN/UXRGjAGOnCCgJa6A6loA6baM=";
> +    sha256 = "sha256-zISgEhUmAfHErq4AelbnSwtKjtxYH//pbLUAlPKxQYk=";
>    };
>  
> -  cargoSha256 = "sha256-K/auhqlL/K6RYE0lHyvSUqK1cOwJBBZD3QTUevZzLXQ=";
> +  cargoSha256 = "sha256-qK8U6BZN7sdBP8CbzsDeewsGulNA/KFVS9vscBxysRg=";

Yea. `<X>hash` is future-proof - in the case of a deprecation of hashing algorithms (like happened with MD5).
