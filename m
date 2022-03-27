From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] got: 0.67 -> 0.68.1
Date: Sun, 27 Mar 2022 10:13:52 +0000
Message-ID: <165415.rc835883781@nixpkgs.nixlore.dev>
In-Reply-To: <165415.patch.63ffdd9703a6@nixpkgs.nixlore.dev>
References: <165415@nixpkgs.nixlore.dev> <165415.patch.63ffdd9703a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165415#discussion_r835883781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/got/default.nix b/pkgs/applications/version-management/got/default.nix
> @@ -2,12 +2,12 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "got";
> -  version = "0.67";
> +  version = "0.68.1";
>  
>    src = fetchurl {
>      url =
>        "https://gameoftrees.org/releases/portable/got-portable-${version}.tar.gz";

```suggestion
    url = "https://gameoftrees.org/releases/portable/got-portable-${version}.tar.gz";
```
