From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyxml-2: update homepage
Date: Sun, 07 Aug 2022 20:02:38 +0000
Message-ID: <185586.rc939716006@nixpkgs.nixlore.dev>
In-Reply-To: <185586.patch.fde48aab2df7@nixpkgs.nixlore.dev>
References: <185586@nixpkgs.nixlore.dev> <185586.patch.fde48aab2df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185586#discussion_r939716006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tinyxml-2/default.nix b/pkgs/development/libraries/tinyxml-2/default.nix
> @@ -14,8 +14,8 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ cmake ];
>  
>    meta = {
> -    description = "A simple, small, efficient, C++ XML parser";
> -    homepage = "http://www.grinninglizard.com/tinyxml2/index.html";
> +    description = "Simple, small, efficient, C++ XML parser";

```suggestion
    description = "A simple, small, efficient, C++ XML parser";
```
