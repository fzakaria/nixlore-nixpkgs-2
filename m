From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-zsh-completions: unstable-2023-01-30 -> 0.5.0
Date: Tue, 08 Aug 2023 05:43:27 +0000
Message-ID: <247818.rc1286619608@nixpkgs.nixlore.dev>
In-Reply-To: <247818.rc1286393856@nixpkgs.nixlore.dev>
References: <247818@nixpkgs.nixlore.dev> <247818.rc1286393856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247818#discussion_r1286619608
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/nix-zsh-completions/default.nix b/pkgs/shells/zsh/nix-zsh-completions/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "nix-community";
>      repo = "nix-zsh-completions";
> -    rev = "6a1bfc024481bdba568f2ced65e02f3a359a7692";
> -    hash = "sha256-aXetjkl5nPuYHHyuX59ywXF+4Xg+PUCV6Y2u+g18gEk=";
> +    rev = version;

I don't have a specific example but here is the comment since when I am doing it systematically: https://github.com/NixOS/nixpkgs/pull/218429#discussion_r1118096472
