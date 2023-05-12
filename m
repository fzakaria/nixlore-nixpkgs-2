From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3: add some modules
Date: Fri, 12 May 2023 17:00:42 +0000
Message-ID: <230370.rc1192609778@nixpkgs.nixlore.dev>
In-Reply-To: <230370.rc1192549899@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev> <230370.rc1192549899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370#discussion_r1192609778
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sourcery/default.nix b/pkgs/development/python-modules/sourcery/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "sourcery-ai";
> +    repo = "sourcery";
> +    rev = "v${version}";
> +    hash = "sha256-KQLTOCMLczUwO6E3uZCdTUfvnr1D3sl4Bw6lWjPXkh8=";
> +  };
> +

`sourcery` was removed from Auto-GPT. Can ignore it.
https://github.com/Significant-Gravitas/Auto-GPT/commit/bb2066df044b301a7d7534faa755888aa4674608
