From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: fixed runtime error for dotnet 3.1 after icu update
Date: Thu, 12 May 2022 13:35:31 +0000
Message-ID: <172335.rc871389978@nixpkgs.nixlore.dev>
In-Reply-To: <172335.patch.e40670371ee1@nixpkgs.nixlore.dev>
References: <172335@nixpkgs.nixlore.dev> <172335.patch.e40670371ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172335#discussion_r871389978
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -22,6 +22,7 @@ rec {
>  
>    # v3.1 (lts)
>    aspnetcore_3_1 = buildAspNetCore {

I believe these entries get automatically generated with the `print-hashes.sh` script so that you can just copy paste them, we might want to add the icu line there as well. 

Thanks for the fix btw!
