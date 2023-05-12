From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3: add some modules
Date: Fri, 12 May 2023 16:55:33 +0000
Message-ID: <230370.rc1192605538@nixpkgs.nixlore.dev>
In-Reply-To: <230370.rc1192549899@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev> <230370.rc1192549899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370#discussion_r1192605538
X-GitHub-Login: drupol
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

Indeed, I just noticed.

This PR has been inspired by the work of @superherointj at: https://github.com/superherointj/nix-auto-gpt/tree/master

Should I get rid of this derivation then?
