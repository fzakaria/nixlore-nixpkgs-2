From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-language-server: fix missing JDK in PATH
Date: Mon, 21 Mar 2022 13:11:48 +0000
Message-ID: <164568.rc831088631@nixpkgs.nixlore.dev>
In-Reply-To: <164568.patch.bc6912323b41@nixpkgs.nixlore.dev>
References: <164568@nixpkgs.nixlore.dev> <164568.patch.bc6912323b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164568#discussion_r831088631
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kotlin-language-server/default.nix b/pkgs/development/tools/kotlin-language-server/default.nix
> @@ -1,11 +1,11 @@
> [...]
>    pname = "kotlin-language-server";
> -  version = "1.2.0";
> -  src = fetchurl {
> +  version = "1.3.0";
> +  src = fetchzip {
>      url = "https://github.com/fwcd/kotlin-language-server/releases/download/${version}/server.zip";
> -    sha256 = "sha256-GXr+sOGa09qeQrfaJYRPsoHULwfMst8tTr4y2cv752k=";
> +    sha256 = "sha256-nqrZoSntomNLUMTni/yoiVhDOJFSFmZeGze8IJhITu0=";

Nit

```suggestion
    hash = "sha256-nqrZoSntomNLUMTni/yoiVhDOJFSFmZeGze8IJhITu0=";
```
