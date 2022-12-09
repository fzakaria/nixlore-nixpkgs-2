From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] augeas: various small improvements
Date: Fri, 09 Dec 2022 06:19:47 +0000
Message-ID: <204097.rc1044123934@nixpkgs.nixlore.dev>
In-Reply-To: <204097.patch.2430ebd34009@nixpkgs.nixlore.dev>
References: <204097@nixpkgs.nixlore.dev> <204097.patch.2430ebd34009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204097#discussion_r1044123934
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/augeas/default.nix b/pkgs/tools/system/augeas/default.nix
> @@ -11,10 +11,12 @@ stdenv.mkDerivation rec {
> [...]
> +  enableParallelBuilding = true;
> +
>    meta = with lib; {
>      description = "Configuration editing tool";
> -    license = licenses.lgpl2;
> -    homepage = "http://augeas.net/";
> +    license = licenses.lgpl2Only;
> +    homepage = "https://augeas.net/";

```suggestion
    homepage = "https://augeas.net/";
    changelog = "http://augeas.net/news.html";
```
