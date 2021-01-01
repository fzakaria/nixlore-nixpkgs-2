From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openbabel: 2.4 -> 3.1.1
Date: Fri, 01 Jan 2021 04:30:40 +0000
Message-ID: <107845.rc550729544@nixpkgs.nixlore.dev>
In-Reply-To: <107845.patch.a8bb8fcab274@nixpkgs.nixlore.dev>
References: <107845@nixpkgs.nixlore.dev> <107845.patch.a8bb8fcab274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107845#discussion_r550729544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openbabel/default.nix b/pkgs/development/libraries/openbabel/default.nix
> @@ -1,34 +1,63 @@
> [...]
> -  # TODO : perl & python bindings;
> -  # TODO : wxGTK: I have no time to compile
> -  # TODO : separate lib and apps
> -  buildInputs = [ zlib libxml2 eigen python cairo pcre ];
> +  buildInputs = [zlib libxml2 eigen python cairo pcre swig rapidjson];
>  
> -  nativeBuildInputs = [ cmake pkgconfig ];
> +  nativeBuildInputs = [cmake pkg-config];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```
