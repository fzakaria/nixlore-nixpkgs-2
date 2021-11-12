From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lucenepp: 3.0.7 -> 3.0.8
Date: Fri, 12 Nov 2021 17:10:04 +0000
Message-ID: <134481.rc748452107@nixpkgs.nixlore.dev>
In-Reply-To: <134481.patch.9f28ca1a2f26@nixpkgs.nixlore.dev>
References: <134481@nixpkgs.nixlore.dev> <134481.patch.9f28ca1a2f26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134481#discussion_r748452107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lucene++/default.nix b/pkgs/development/libraries/lucene++/default.nix
> @@ -1,28 +1,36 @@
> [...]
> +     substituteInPlace src/test/CMakeLists.txt \
> +            --replace "add_subdirectory(gtest)" ""
>    '';
>  
> -  cmakeFlags = [ "-DGTEST_INCLUDE_DIR=${gtest}/include" ];
> -  nativeBuildInputs = [ cmake ];
> -  buildInputs = [ boost gtest ];
> +  checkPhase= ''

```suggestion
  checkPhase = ''
```
