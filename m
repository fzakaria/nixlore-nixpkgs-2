From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dmarc-metrics-exporter: 0.6.1 -> 0.8.0
Date: Mon, 19 Dec 2022 15:18:49 +0000
Message-ID: <206523.rc1052332595@nixpkgs.nixlore.dev>
In-Reply-To: <206523.patch.29ad89a851f2@nixpkgs.nixlore.dev>
References: <206523@nixpkgs.nixlore.dev> <206523.patch.29ad89a851f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206523#discussion_r1052332595
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
> @@ -11,21 +11,24 @@
> [...]
>      owner = "encode";
>      repo = pname;
>      rev = version;
> -    hash = "sha256-nxtDqYh2OmDtoV10CEBGYQrQBf+Xtuf5k9yR6UfCgYc=";
> +    hash = "sha256-yca6JI3/aqdZF7SxFeYr84GOeQnLBmbm1dIXjngX9Ng=";
>    };
>  
> +  format = "pyproject";

We usually put this above `src`.
