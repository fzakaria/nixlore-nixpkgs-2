From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:04:05 +0000
Message-ID: <104662.rc528654947@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528654947
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/xmp/default.nix b/pkgs/applications/audio/xmp/default.nix
> @@ -1,20 +1,21 @@
> [...]
> -    platforms   = platforms.linux;
> -  };
> +  pname = "xmp";
> +  version = "4.1.0";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/xmp/xmp/${name}.tar.gz";
> +    url = "mirror://sourceforge/xmp/xmp/${pname}-${version}.tar.gz";

```suggestion
    url = "mirror://sourceforge/${pname}/${pname}/${pname}-${version}.tar.gz";
```
