From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httm: 0.10.10 -> 0.10.12
Date: Sun, 29 May 2022 23:36:57 +0000
Message-ID: <175340.rc884339623@nixpkgs.nixlore.dev>
In-Reply-To: <175340.patch.6b1b89f6b60e@nixpkgs.nixlore.dev>
References: <175340@nixpkgs.nixlore.dev> <175340.patch.6b1b89f6b60e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175340#discussion_r884339623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/httm/default.nix b/pkgs/tools/filesystems/httm/default.nix
> @@ -1,19 +1,23 @@
> [...]
> +    sha256 = "Q69XltTdJgRLCwjt+oLSUWexO3MGd2HB11dN/edRGes=";
>    };
>  
> -  cargoSha256 = "zpcfywc2TZQksLugb6fWTN+/wu3aq6AoaNnzc+3V78w=";
> +  cargoSha256 = "2nQE/5SPAaih4TunHgZHcYKPoAaA+4KDLxxcK0RLUgw=";
>  
> -  nativeBuildInputs = [ installShellFiles ];
> +  nativeBuildInputs = [installShellFiles];

```suggestion
  nativeBuildInputs = [ installShellFiles ];
```
