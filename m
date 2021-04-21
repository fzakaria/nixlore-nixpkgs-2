From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasquatch: 4.3 -> 4.4
Date: Wed, 21 Apr 2021 00:42:48 +0000
Message-ID: <119996.rc617125515@nixpkgs.nixlore.dev>
In-Reply-To: <119996.patch.e319d520dda1@nixpkgs.nixlore.dev>
References: <119996@nixpkgs.nixlore.dev> <119996.patch.e319d520dda1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119996#discussion_r617125515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sasquatch/default.nix b/pkgs/tools/filesystems/sasquatch/default.nix
> @@ -1,34 +1,45 @@
> [...]
> -  version = "4.3";
> +  version = "4.4";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/squashfs/squashfs4.3.tar.gz";
> -    sha256 = "1xpklm0y43nd9i6jw43y2xh5zvlmj9ar2rvknh0bh7kv8c95aq0d";
> +    url = "mirror://sourceforge/squashfs/squashfs4.4.tar.gz";
> +    sha256 = "qYGz8/IFS1ouZYhRo8BqJGCtBKmopkXgr+Bjpj/bsH4=";

```suggestion
    url = "mirror://sourceforge/squashfs/squashfs${version}.tar.gz";
    sha256 = "qYGz8/IFS1ouZYhRo8BqJGCtBKmopkXgr+Bjpj/bsH4=";
```
