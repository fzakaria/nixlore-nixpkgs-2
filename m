From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.38.3 -> 0.41.1
Date: Fri, 04 Jun 2021 08:30:14 +0000
Message-ID: <125432.rc645391509@nixpkgs.nixlore.dev>
In-Reply-To: <125432.patch.ed22a2a78dba@nixpkgs.nixlore.dev>
References: <125432@nixpkgs.nixlore.dev> <125432.patch.ed22a2a78dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125432#discussion_r645391509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -24,32 +24,31 @@ stdenv.mkDerivation (rec {
> [...]
> +    url = "https://github.com/google/benchmark/archive/v1.5.2.tar.gz";
> +    sha256 = "033hgsc76bcii1gwd8hdc7z1iqdnggk4f8cq0hzh98dsjsvxmjyw";
>    };
>  
>    nativeBuildInputs = [ cmake makeWrapper which ];
>    buildInputs = [ libxml2 z3 ];
> -  propagatedBuildInputs = [ cc ];
> +  propagatedBuildInputs = [ ];

```suggestion
```
