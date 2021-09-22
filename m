From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: add build for JNI libraries
Date: Wed, 22 Sep 2021 20:44:14 +0000
Message-ID: <138894.rc714296758@nixpkgs.nixlore.dev>
In-Reply-To: <138894.patch.447e08c3dad8@nixpkgs.nixlore.dev>
References: <138894@nixpkgs.nixlore.dev> <138894.patch.447e08c3dad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138894#discussion_r714296758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/sleuthkit/default.nix b/pkgs/tools/system/sleuthkit/default.nix
> @@ -1,9 +1,47 @@
> [...]
>  stdenv.mkDerivation rec {
>    version = "4.11.0";
>    pname = "sleuthkit";
>  
> +  rdeps = stdenv.mkDerivation rec {
> +    # Fetch libraries using a fixed output derivation
> +
> +    version = "1.0";

```suggestion
  # Fetch libraries using a fixed output derivation
  rdeps = stdenv.mkDerivation rec {
    version = "1.0";
```
