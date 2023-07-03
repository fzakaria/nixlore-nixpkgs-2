From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geomyidae: 0.51 -> 0.69
Date: Mon, 03 Jul 2023 21:30:55 +0000
Message-ID: <241307.rc1251292118@nixpkgs.nixlore.dev>
In-Reply-To: <241307.patch.3f1ebb25f050@nixpkgs.nixlore.dev>
References: <241307@nixpkgs.nixlore.dev> <241307.patch.3f1ebb25f050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241307#discussion_r1251292118
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gopher/geomyidae/default.nix b/pkgs/applications/networking/gopher/geomyidae/default.nix
> @@ -3,11 +3,11 @@
> [...]
>    pname = "geomyidae";
> -  version = "0.51";
> +  version = "0.69";
>  
>    src = fetchurl {
>      url = "gopher://bitreich.org/9/scm/geomyidae/tag/geomyidae-v${version}.tar.gz";
> -    sha512 = "3lGAa7BCrspGBcQqjduBkIACpf3u/CkeSCBnaJ3rrz3OIidn4o4dNwZNe7u8swaJxN2dhDSKKeVT3RnFQUaXdg==";
> +    sha256 = "sha256-C0mAjyS2wZVipXP/sKxa/d7gDyYQ/MvmwqQ/QMzmcRE=";

```suggestion
    hash = "sha256-C0mAjyS2wZVipXP/sKxa/d7gDyYQ/MvmwqQ/QMzmcRE=";
```
