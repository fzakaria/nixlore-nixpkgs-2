From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chroma: 0.8.1 -> 0.8.2
Date: Fri, 11 Dec 2020 07:43:22 +0000
Message-ID: <104494.rc540749398@nixpkgs.nixlore.dev>
In-Reply-To: <104494.patch.b3aed95a6ece@nixpkgs.nixlore.dev>
References: <104494@nixpkgs.nixlore.dev> <104494.patch.b3aed95a6ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104494#discussion_r540749398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/chroma/default.nix b/pkgs/tools/text/chroma/default.nix
> @@ -1,16 +1,32 @@
> [...]
> -    owner  = "alecthomas";
> -    repo   = "chroma";
> +  src = fetchgit {
> +    url    = "https://github.com/alecthomas/chroma.git";
>      rev    = "v${version}";
> -    sha256 = "1gwwfn26aipzzvyy466gi6r54ypfy3ylnbi8c4xwch9pkgw16w98";
> +    sha256 = "0q14i7gk6vlcfvqzp0h4qz4f27wnskgzshpkk2nw03nirdcjhpsd";
> +    leaveDotGit = true;

Do we really require .git? Can we easily patch it so that it is not required?
