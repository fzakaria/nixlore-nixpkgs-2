From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysolfc: 2.16.0 -> 2.20.1
Date: Sat, 01 Jul 2023 21:29:39 +0000
Message-ID: <240599.rc1248983466@nixpkgs.nixlore.dev>
In-Reply-To: <240599.patch.eda43a206a96@nixpkgs.nixlore.dev>
References: <240599@nixpkgs.nixlore.dev> <240599.patch.eda43a206a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240599#discussion_r1248983466
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pysolfc/default.nix b/pkgs/games/pysolfc/default.nix
> @@ -1,25 +1,42 @@
> [...]
> -    sha256 = "sha256-0ji6jY7zJFaaaJdInaULKUou+u934RMzYjxVDGVHbE0=";
> +    url = "https://versaweb.dl.sourceforge.net/project/pysolfc/PySolFC-Cardsets/PySolFC-Cardsets-2.2/PySolFC-Cardsets-2.2.tar.bz2";
> +    sha256 = "sha256-mWJ0l9rvn9KeZ9rCWy7VjngJzJtSQSmG8zGcYFE4yM0=";
> +  };
> +
> +  music = fetchzip {
> +    url = "https://versaweb.dl.sourceforge.net/project/pysolfc/PySol-Music/PySol-Music-4.50/pysol-music-4.50.tar.xz";
> +    sha256 = "sha256-sOl5U98aIorrQHJRy34s0HHaSW8hMUE7q84FMQAj5Yg=";

```suggestion
    hash = "sha256-sOl5U98aIorrQHJRy34s0HHaSW8hMUE7q84FMQAj5Yg=";
```
