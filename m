From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging-next] python3Packages.deepdiff: fix build
Date: Sat, 17 Apr 2021 14:18:25 +0000
Message-ID: <119703.rc615260581@nixpkgs.nixlore.dev>
In-Reply-To: <119703.rc615248876@nixpkgs.nixlore.dev>
References: <119703@nixpkgs.nixlore.dev> <119703.rc615248876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119703#discussion_r615260581
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clevercsv/default.nix b/pkgs/development/python-modules/clevercsv/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "clevercsv"
> +    "clevercsv.cparser"
> +  ];
> +
> +  # tests cannot import clevercsv package
> +  doCheck = false;

Fixed. see comment.
