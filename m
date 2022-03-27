From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monit: 5.31.0 -> 5.32.0
Date: Sun, 27 Mar 2022 15:15:13 +0000
Message-ID: <165925.rc835922182@nixpkgs.nixlore.dev>
In-Reply-To: <165925.patch.d3fb4568b3e9@nixpkgs.nixlore.dev>
References: <165925@nixpkgs.nixlore.dev> <165925.patch.d3fb4568b3e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165925#discussion_r835922182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/monit/default.nix b/pkgs/tools/system/monit/default.nix
> @@ -12,11 +12,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "monit";
> -  version = "5.31.0";
> +  version = "5.32.0";
>  
>    src = fetchurl {
>      url = "${meta.homepage}dist/monit-${version}.tar.gz";

```suggestion
    url = "https://mmonit.com/monit/dist/monit-${version}.tar.gz";
```
