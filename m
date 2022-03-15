From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] treewide: fetchFromGitHub
Date: Tue, 15 Mar 2022 18:37:34 +0000
Message-ID: <164248.rc827299937@nixpkgs.nixlore.dev>
In-Reply-To: <164248@nixpkgs.nixlore.dev>
References: <164248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164248#discussion_r827299937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm.nix b/pkgs/development/compilers/elm/packages/elm.nix
> @@ -10,10 +10,11 @@
> [...]
> -    url = "https://github.com/elm/compiler";
> -    sha256 = "1rdg3xp3js9xadclk3cdypkscm5wahgsfmm4ldcw3xswzhw6ri8w";
> +  src = fetchFromGitHub {
> +    owner = "elm";
> +    repo = "compiler";
>      rev = "c9aefb6230f5e0bda03205ab0499f6e4af924495";
> +    sha256 = "sha256-HMVsOPxc98FZo6RWpx9UvFSm5/WNjUlZUz1pOW4fr+U=";
>      fetchSubmodules = true;

```suggestion
```
has no submodules.
