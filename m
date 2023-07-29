From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stgit 2.3.0 -> 2.3.2
Date: Sat, 29 Jul 2023 21:34:15 +0000
Message-ID: <245862.rc1278428767@nixpkgs.nixlore.dev>
In-Reply-To: <245862.patch.e98124d0b36b@nixpkgs.nixlore.dev>
References: <245862@nixpkgs.nixlore.dev> <245862.patch.e98124d0b36b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245862#discussion_r1278428767
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/stgit/default.nix b/pkgs/applications/version-management/stgit/default.nix
> @@ -13,19 +13,20 @@
> [...]
> +  version = "2.3.1";
>  
>    src = fetchFromGitHub {
>      owner = "stacked-git";
>      repo = "stgit";
>      rev = "v${version}";
> -    sha256 = "sha256-pGGLY/Hu62dT3KP9GH9YmPg6hePDoPdijJtmap5gpEA=";
> +    sha256 = "sha256-qkozoOksDEbTlu5ph6dQrSpQ/K0DIDpwmG9SzGvTv7c=";

```suggestion
    hash = "sha256-qkozoOksDEbTlu5ph6dQrSpQ/K0DIDpwmG9SzGvTv7c=";
```
