From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] proj: 7.2.1 -> 8.1.1
Date: Mon, 20 Sep 2021 09:12:40 +0000
Message-ID: <138479.rc711996932@nixpkgs.nixlore.dev>
In-Reply-To: <138479.patch.98c8fc6fd017@nixpkgs.nixlore.dev>
References: <138479@nixpkgs.nixlore.dev> <138479.patch.98c8fc6fd017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138479#discussion_r711996932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/gplates/default.nix b/pkgs/applications/science/misc/gplates/default.nix
> @@ -1,31 +1,69 @@
> [...]
>    pname = "gplates";
> -  version = "2.2.0";
> +  version = "2.3.0";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/gplates/${pname}-${version}-unixsrc.tar.bz2";
> -    sha256 = "1jrcv498vpcs8xklhbsgg12yfa90f96p2mwq6x5sjnrlpf8mh50b";
> +    name = "gplates_2.3.0_src.tar.bz2";

```suggestion
    name = "gplates_${version}_src.tar.bz2";
```
