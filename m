From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replace: fix URL and hash
Date: Thu, 03 Jun 2021 15:51:50 +0000
Message-ID: <125431.rc644914784@nixpkgs.nixlore.dev>
In-Reply-To: <125431.patch.908569cf06be@nixpkgs.nixlore.dev>
References: <125431@nixpkgs.nixlore.dev> <125431.patch.908569cf06be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125431#discussion_r644914784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/replace/default.nix b/pkgs/tools/text/replace/default.nix
> @@ -4,8 +4,8 @@ stdenv.mkDerivation {
>    name = "replace-2.24";
>  
>    src = fetchurl {
> -    url = "ftp://hpux.connect.org.uk/hpux/Users/replace-2.24/replace-2.24-src-11.11.tar.gz";
> -    sha256 = "1c2nkxx83vmlh1v3ib6r2xqh121gdb1rharwsimcb2h0xwc558dm";
> +    url = "http://hpux.connect.org.uk/ftp/hpux/Users/replace-2.24/replace-2.24-src-11.31.tar.gz";

```suggestion
    url = "http://hpux.connect.org.uk/ftp/hpux/Users/replace-2.24/replace-${version}-src-11.31.tar.gz";
```
