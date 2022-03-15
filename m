From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] treewide: fetchFromGitHub
Date: Tue, 15 Mar 2022 18:38:01 +0000
Message-ID: <164248.rc827300311@nixpkgs.nixlore.dev>
In-Reply-To: <164248@nixpkgs.nixlore.dev>
References: <164248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164248#discussion_r827300311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-instrument.nix b/pkgs/development/compilers/elm/packages/elm-instrument.nix
> @@ -1,17 +1,18 @@
> [...]
> -    url = "https://github.com/zwilias/elm-instrument";
> -    sha256 = "167d7l2547zxdj7i60r6vazznd9ichwc0bqckh3vrh46glkz06jv";
> +  src = fetchFromGitHub {
> +    owner = "zwilias";
> +    repo = "elm-instrument";
>      rev = "63e15bb5ec5f812e248e61b6944189fa4a0aee4e";
> +    sha256 = "sha256-WxrwJ32GwLwHnAwvwDhkMTX7v9omAxOPbP0fUgQ97Zg=";
>      fetchSubmodules = true;

```suggestion
```
