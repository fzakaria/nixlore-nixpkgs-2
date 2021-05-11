From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: 0.11.13 -> 0.12.3
Date: Tue, 11 May 2021 16:07:33 +0000
Message-ID: <122594.rc630323874@nixpkgs.nixlore.dev>
In-Reply-To: <122594.patch.f0c88117e842@nixpkgs.nixlore.dev>
References: <122594@nixpkgs.nixlore.dev> <122594.patch.f0c88117e842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122594#discussion_r630323874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -30,12 +30,12 @@ let
> [...]
>  in stdenv.mkDerivation rec {
>    pname = "obsidian";
> -  version = "0.11.13";
> +  version = "0.12.3";
>  
>    src = fetchurl {
>      url =
>        "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/obsidian-${version}.tar.gz";

```suggestion
    url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/obsidian-${version}.tar.gz";
```
