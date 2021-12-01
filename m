From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materia-theme: 20200916 -> 20210322
Date: Wed, 01 Dec 2021 23:49:55 +0000
Message-ID: <148220.rc760659009@nixpkgs.nixlore.dev>
In-Reply-To: <148220.patch.5b0af75786ec@nixpkgs.nixlore.dev>
References: <148220@nixpkgs.nixlore.dev> <148220.patch.5b0af75786ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148220#discussion_r760659009
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/materia-theme/default.nix b/pkgs/data/themes/materia-theme/default.nix
> @@ -11,30 +12,21 @@
> [...]
> +  version = "20210322";
>  
>    src = fetchFromGitHub {
>      owner = "nana-4";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "0qaxxafsn5zd2ysgr0jyv5j73360mfdmxyd55askswlsfphssn74";
> +    sha256 = "sha256:1fsicmcni70jkl4jb3fvh7yv0v9jhb8nwjzdq8vfwn256qyk0xvl";

```suggestion
    sha256 = "1fsicmcni70jkl4jb3fvh7yv0v9jhb8nwjzdq8vfwn256qyk0xvl";
```
