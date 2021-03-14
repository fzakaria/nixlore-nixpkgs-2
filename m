From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashlink: init at 1.11
Date: Sun, 14 Mar 2021 16:53:24 +0000
Message-ID: <116321.rc593929388@nixpkgs.nixlore.dev>
In-Reply-To: <116321.patch.1051ee5493f4@nixpkgs.nixlore.dev>
References: <116321@nixpkgs.nixlore.dev> <116321.patch.1051ee5493f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116321#discussion_r593929388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10295,6 +10295,8 @@ in
>        graphviz = graphviz-nox;
>      });
>  
> +  hashlink = callPackage ../development/compilers/hashlink {};

```suggestion
  hashlink = callPackage ../development/compilers/hashlink { };
```
