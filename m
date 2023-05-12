From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3: add some modules
Date: Fri, 12 May 2023 16:00:51 +0000
Message-ID: <230370.rc1192550186@nixpkgs.nixlore.dev>
In-Reply-To: <230370.r1424775400@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev> <230370.r1424775400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370#discussion_r1192550186
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sourcery/default.nix b/pkgs/development/python-modules/sourcery/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "sourcery-ai";
> +    repo = "sourcery";
> +    rev = "v${version}";
> +    hash = "sha256-KQLTOCMLczUwO6E3uZCdTUfvnr1D3sl4Bw6lWjPXkh8=";
> +  };
> +
> +  meta = {
> +    description = "A Python library that automatically reviews and improves Python code";

add a changelog pattern

https://github.com/sourcery-ai/sourcery/releases/tag/v1.2.0
