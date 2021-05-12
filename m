From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gremlin-console: 3.4.10 -> 3.5.0
Date: Wed, 12 May 2021 21:22:15 +0000
Message-ID: <122772.rc631410720@nixpkgs.nixlore.dev>
In-Reply-To: <122772.patch.a4ae041a22ae@nixpkgs.nixlore.dev>
References: <122772@nixpkgs.nixlore.dev> <122772.patch.a4ae041a22ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122772#discussion_r631410720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gremlin-console/default.nix b/pkgs/applications/misc/gremlin-console/default.nix
> @@ -2,10 +2,10 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "gremlin-console";
> -  version = "3.4.10";
> +  version = "3.5.0";
>    src = fetchzip {
>      url = "http://www-eu.apache.org/dist/tinkerpop/${version}/apache-tinkerpop-gremlin-console-${version}-bin.zip";

```suggestion
    url = "https://downloads.apache.org/tinkerpop/${version}/apache-tinkerpop-gremlin-console-${version}-bin.zip";
```
