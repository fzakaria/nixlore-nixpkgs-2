From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:05:38 +0000
Message-ID: <126993.rc652836688@nixpkgs.nixlore.dev>
In-Reply-To: <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
References: <126993@nixpkgs.nixlore.dev> <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126993#discussion_r652836688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wtk/default.nix b/pkgs/development/libraries/wtk/default.nix
> @@ -3,11 +3,12 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  name = "sun-java-wtk-2.5.2_01";
> +  pname = "sun-java-wtk";
> +  version = "2.5.2_01";
>  
>    src = requireFile {
>      url = meta.homepage;

```suggestion
    url = "http://java.sun.com/products/sjwtoolkit/download.html";
```
