From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_frama-c:_23.0-rc1_=E2=86=92_23.0?=
Date: Mon, 12 Jul 2021 01:30:29 +0000
Message-ID: <129768.rc667571355@nixpkgs.nixlore.dev>
In-Reply-To: <129768.patch.50115be13255@nixpkgs.nixlore.dev>
References: <129768@nixpkgs.nixlore.dev> <129768.patch.50115be13255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129768#discussion_r667571355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/frama-c/default.nix b/pkgs/development/tools/analysis/frama-c/default.nix
> @@ -31,12 +31,12 @@ in
> [...]
>  stdenv.mkDerivation rec {
>    pname = "frama-c";
> -  version = "23.0-rc1";
> +  version = "23.0";
>    slang   = "Vanadium";
>  
>    src = fetchurl {
>      url    = "http://frama-c.com/download/frama-c-${version}-${slang}.tar.gz";

```suggestion
    url    = "https://frama-c.com/download/frama-c-${version}-${slang}.tar.gz";
```
