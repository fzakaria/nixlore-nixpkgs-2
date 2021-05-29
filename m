From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papi: 5.6.0 -> 6.0.0.1
Date: Sat, 29 May 2021 01:11:56 +0000
Message-ID: <124223.rc641869115@nixpkgs.nixlore.dev>
In-Reply-To: <124223.patch.1421309df479@nixpkgs.nixlore.dev>
References: <124223@nixpkgs.nixlore.dev> <124223.patch.1421309df479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124223#discussion_r641869115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/benchmark/papi/default.nix b/pkgs/development/libraries/science/benchmark/papi/default.nix
> @@ -3,16 +3,14 @@
> [...]
> -  version = "5.6.0";
> +  version = "6.0.0.1";
>    pname = "papi";
>  
>    src = fetchurl {
> -    url = "https://bitbucket.org/icl/papi/get/papi-5-6-0-t.tar.gz";
> -    sha256 = "13mngf9kl0y2wfxqvkad0smdaag7k8fvw82b4312gx62nwhc1i6r";
> +    url = "https://bitbucket.org/icl/papi/get/papi-6-0-0-1-t.tar.gz";

```suggestion
    url = "https://bitbucket.org/icl/papi/get/papi-${replaceStrings ["."] ["-"] version}-t.tar.gz";
```
