From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokio-console: 0.1.3 -> 0.1.7
Date: Sun, 23 Oct 2022 15:04:19 +0000
Message-ID: <197202.rc1002724592@nixpkgs.nixlore.dev>
In-Reply-To: <197202.rc1002720200@nixpkgs.nixlore.dev>
References: <197202@nixpkgs.nixlore.dev> <197202.rc1002720200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197202#discussion_r1002724592
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tokio-console/default.nix b/pkgs/development/tools/tokio-console/default.nix
> @@ -6,24 +6,33 @@
> [...]
>    };
>  
> -  cargoSha256 = "sha256-584EC9x7tJE3pHqgQVh6LWKuCgLXuBBEnaPvo1A8RIs=";
> +  cargoSha256 = "sha256-K/auhqlL/K6RYE0lHyvSUqK1cOwJBBZD3QTUevZzLXQ=";
>  
>    nativeBuildInputs = [ protobuf ];
>  
> +  # uses currently unable tokio features

That should say unstable, i'll amend the commit to fix that typo
