From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcrl2: 201707 -> 202006
Date: Wed, 23 Dec 2020 07:05:45 +0000
Message-ID: <107441.rc547734732@nixpkgs.nixlore.dev>
In-Reply-To: <107441.patch.8b91d886e7c8@nixpkgs.nixlore.dev>
References: <107441@nixpkgs.nixlore.dev> <107441.patch.8b91d886e7c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107441#discussion_r547734732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/mcrl2/default.nix b/pkgs/applications/science/logic/mcrl2/default.nix
> @@ -1,19 +1,20 @@
> [...]
> -  build_nr = "1";
> +  version = "202006";
>    pname = "mcrl2";
>  
>    src = fetchurl {
> -    url = "https://www.mcrl2.org/download/release/mcrl2-${version}.${build_nr}.tar.gz";
> -    sha256 = "1c8h94ja7271ph61zrcgnjgblxppld6v22f7f900prjgzbcfy14m";
> +    url = "https://www.mcrl2.org/download/release/mcrl2-${version}.0.tar.gz";

```suggestion
    url = "https://www.mcrl2.org/download/release/mcrl2-${version}.tar.gz";
```
