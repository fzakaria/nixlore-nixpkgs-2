From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.301 -> 6.0.400, refactor to streamline dotnet updates
Date: Fri, 05 Aug 2022 13:48:57 +0000
Message-ID: <181512.rc938834860@nixpkgs.nixlore.dev>
In-Reply-To: <181512.rc937981213@nixpkgs.nixlore.dev>
References: <181512@nixpkgs.nixlore.dev> <181512.rc937981213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181512#discussion_r938834860
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/print-hashes.sh b/pkgs/development/compilers/dotnet/print-hashes.sh
> @@ -46,11 +46,117 @@ platform_sources () {
> [...]
> +      };"
>      done
>      echo "    };"
>  }
>  
> +sdk_packages () {
> +    local version=$1
> +    local pkgs=( \

I added some comments with explanations, let me know if its enough
