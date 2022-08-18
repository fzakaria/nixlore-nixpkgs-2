From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: init 7.0
Date: Thu, 18 Aug 2022 21:16:05 +0000
Message-ID: <187133.rc949609155@nixpkgs.nixlore.dev>
In-Reply-To: <187133.rc949593479@nixpkgs.nixlore.dev>
References: <187133@nixpkgs.nixlore.dev> <187133.rc949593479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187133#discussion_r949609155
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
> @@ -51,7 +51,7 @@ platform_sources () {
>      echo "    };"
>  }
>  
> -sdk_packages () {
> +aspnetcore_packages () {

This is because the version for ASP.NET Core is different from the .NET Runtime version
