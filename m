From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:07:59 +0000
Message-ID: <104662.rc528656993@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528656993
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/conspy/default.nix b/pkgs/os-specific/linux/conspy/default.nix
> @@ -1,10 +1,10 @@
> [...]
>    s = # Generated upstream information
>    rec {
> -    baseName="conspy";
> +    pname="conspy";
>      version="1.16";
> -    name="${baseName}-${version}";
>      hash="02andak806vd04bgjlr0y0d2ddx7cazyf8nvca80vlh8x94gcppf";
>      url="mirror://sourceforge/project/conspy/conspy-1.16-1/conspy-1.16.tar.gz";

```suggestion
    url="mirror://sourceforge/project/${pname}/${pname}-${version}-1/${pname}-${version}.tar.gz";
```
