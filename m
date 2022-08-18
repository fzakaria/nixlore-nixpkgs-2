From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: init 7.0
Date: Thu, 18 Aug 2022 20:55:24 +0000
Message-ID: <187133.rc949593479@nixpkgs.nixlore.dev>
In-Reply-To: <187133.patch.f50bf5864827@nixpkgs.nixlore.dev>
References: <187133@nixpkgs.nixlore.dev> <187133.patch.f50bf5864827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187133#discussion_r949593479
X-GitHub-Login: IvarWithoutBones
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

Any particular reason this is done in a seperate function? Seeing how they're all propagated for the SDK package unconditionally a comment in the `pkgs` list would suffice id say
