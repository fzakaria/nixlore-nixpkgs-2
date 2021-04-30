From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] createrepo_c: 0.11.1 -> 0.17.1
Date: Fri, 30 Apr 2021 12:33:28 +0000
Message-ID: <120906.rc623840999@nixpkgs.nixlore.dev>
In-Reply-To: <120906.patch.a9d6bc1cdb98@nixpkgs.nixlore.dev>
References: <120906@nixpkgs.nixlore.dev> <120906.patch.a9d6bc1cdb98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120906#discussion_r623840999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/createrepo_c/default.nix b/pkgs/tools/package-management/createrepo_c/default.nix
> @@ -23,15 +25,15 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ cmake pkg-config rpm ];
>  
> -  buildInputs = [ bzip2 expat glib curl libxml2 python3 rpm openssl sqlite file xz pcre bash-completion ];
> +  buildInputs = [ bzip2 expat glib curl libxml2 python3 openssl sqlite file xz pcre bash-completion zstd zchunk libmodulemd ];
>  
>    meta = with lib; {
>      description = "C implementation of createrepo";
>      homepage    = "http://rpm-software-management.github.io/createrepo_c/";

```suggestion
    homepage    = "https://rpm-software-management.github.io/createrepo_c/";
```
