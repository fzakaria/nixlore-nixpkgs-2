From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libde265: fix CVE-2022-1253
Date: Wed, 11 May 2022 14:58:12 +0000
Message-ID: <172536.rc870422887@nixpkgs.nixlore.dev>
In-Reply-To: <172536.patch.0bc6dafb12b7@nixpkgs.nixlore.dev>
References: <172536@nixpkgs.nixlore.dev> <172536.patch.0bc6dafb12b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172536#discussion_r870422887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libde265/default.nix b/pkgs/development/libraries/libde265/default.nix
> @@ -11,6 +11,14 @@ stdenv.mkDerivation rec {
>      sha256 = "1dzflqbk248lz5ws0ni5acmf32b3rmnq5gsfaz7691qqjxkl1zml";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "CVE-2022-1253.patch"

```suggestion
      name = "CVE-2022-1253.patch";
```
