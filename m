From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.17.2 -> 1.17.3
Date: Sat, 15 Oct 2022 21:42:46 +0000
Message-ID: <196187.rc996357796@nixpkgs.nixlore.dev>
In-Reply-To: <196187.rc996357472@nixpkgs.nixlore.dev>
References: <196187@nixpkgs.nixlore.dev> <196187.rc996357472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196187#discussion_r996357796
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
> @@ -14,12 +14,12 @@
> [...]
>  buildGoPackage rec {
>    pname = "gitea";
> -  version = "1.17.2";
> +  version = "1.17.3";
>  
>    # not fetching directly from the git repo, because that lacks several vendor files for the web UI
>    src = fetchurl {
>      url = "https://github.com/go-gitea/gitea/releases/download/v${version}/gitea-src-${version}.tar.gz";

```suggestion
    url = "https://dl.gitea.io/gitea/${version}/gitea-src-${version}.tar.gz";
```
