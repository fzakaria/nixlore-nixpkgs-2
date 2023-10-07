From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ballerina: 2201.6.0 -> 2201.8.1
Date: Sat, 07 Oct 2023 06:35:44 +0000
Message-ID: <259514.rc1349473414@nixpkgs.nixlore.dev>
In-Reply-To: <259514.patch.5ead2ba844ac@nixpkgs.nixlore.dev>
References: <259514@nixpkgs.nixlore.dev> <259514.patch.5ead2ba844ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259514#discussion_r1349473414
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ballerina/default.nix b/pkgs/development/compilers/ballerina/default.nix
> @@ -1,14 +1,14 @@
> [...]
>  in stdenv.mkDerivation {
>    pname = "ballerina";
>    inherit version;
>  
>    src = fetchzip {
>      url = "https://dist.ballerina.io/downloads/${version}/ballerina-${version}-${codeName}.zip";
> -    sha256 = "sha256-yttRswqNq8Tam1OwnC9klwrryDDqdHMzzRs9T9pYlnU=";
> +    sha256 = "sha256-or50urGgZMdoV2xi8/UWMcwnN+GL0j15s6jGCIhhiP4=";

non-blocking
```suggestion
    hash = "sha256-or50urGgZMdoV2xi8/UWMcwnN+GL0j15s6jGCIhhiP4=";
```
