From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.207.0 -> 0.208.0
Date: Tue, 13 Jun 2023 10:40:20 +0000
Message-ID: <237465.rc1227918173@nixpkgs.nixlore.dev>
In-Reply-To: <237465.patch.fb7456dbd628@nixpkgs.nixlore.dev>
References: <237465@nixpkgs.nixlore.dev> <237465.patch.fb7456dbd628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237465#discussion_r1227918173
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/flow/default.nix b/pkgs/development/tools/analysis/flow/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.208.0";
>  
>    src = fetchFromGitHub {
>      owner = "facebook";
>      repo = "flow";
>      rev = "v${version}";
> -    sha256 = "sha256-0qEo1drdtIxdZriaLNm+T1J00wJoeBbtox5LDmrLX4Y=";
> +    sha256 = "sha256-fZWSTSq8C4LwOuZaR4HtxJ5jwVKqmcIzf2zTyHeK1Cs=";

```suggestion
    hash = "sha256-fZWSTSq8C4LwOuZaR4HtxJ5jwVKqmcIzf2zTyHeK1Cs=";
```
