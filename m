From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpg_query: init at 13-2.0.4
Date: Sun, 21 Mar 2021 00:50:04 +0000
Message-ID: <117080.rc598201230@nixpkgs.nixlore.dev>
In-Reply-To: <117080.patch.8c75d49d43fc@nixpkgs.nixlore.dev>
References: <117080@nixpkgs.nixlore.dev> <117080.patch.8c75d49d43fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117080#discussion_r598201230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpg_query/default.nix b/pkgs/development/libraries/libpg_query/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "libpg_query";
> +    rev = version;
> +    sha256 = "1wv5ga7pzq8y8ra1q01ndcizslcccx1rv57s3plj64qqb35rix4d";
> +  };
> +
> +  nativeBuildInputs = [ which ];
> +
> +  makeFlags = "build";

```suggestion
  makeFlags = [ "build" ];
```
