From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gscan2pdf: 2.12.4 -> 2.12.5
Date: Fri, 18 Feb 2022 16:44:09 +0000
Message-ID: <160510.rc810168298@nixpkgs.nixlore.dev>
In-Reply-To: <160510.patch.2f6d20c47bf1@nixpkgs.nixlore.dev>
References: <160510@nixpkgs.nixlore.dev> <160510.patch.2f6d20c47bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160510#discussion_r810168298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gscan2pdf/default.nix b/pkgs/applications/graphics/gscan2pdf/default.nix
> @@ -10,11 +10,11 @@ with lib;
> [...]
>    pname = "gscan2pdf";
> -  version = "2.12.4";
> +  version = "2.12.5";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/gscan2pdf/${version}/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-UrBt0QkSk7IP4mZYFoxFNJQ1Qmcb53CemvlYfsxjZ/s=";
> +    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.xz";

```suggestion
    url = "mirror://sourceforge/gscan2pdf/gscan2pdf-${version}.tar.xz";
```

this makes the URL easier to read.
