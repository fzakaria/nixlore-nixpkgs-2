From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-zsh-completions: unstable-2023-01-30 -> 0.5.0
Date: Mon, 07 Aug 2023 21:24:29 +0000
Message-ID: <247818.rc1286396263@nixpkgs.nixlore.dev>
In-Reply-To: <247818.rc1286393856@nixpkgs.nixlore.dev>
References: <247818@nixpkgs.nixlore.dev> <247818.rc1286393856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247818#discussion_r1286396263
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

It is a recommended practice that maintainers told me to follow from now on.
In most cases it is not required but in some situations it disambiguates tags from branches.
