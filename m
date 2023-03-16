From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: updated runtime hash
Date: Thu, 16 Mar 2023 10:26:55 +0000
Message-ID: <221438.rc1138434165@nixpkgs.nixlore.dev>
In-Reply-To: <221438.rc1138248070@nixpkgs.nixlore.dev>
References: <221438@nixpkgs.nixlore.dev> <221438.rc1138248070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221438#discussion_r1138434165
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -9,7 +9,7 @@ let
>      owner = "dotnet";
>      repo = "runtime";
>      rev = coreclr-version;
> -    sha256 = "sha256-kBYb0Uw1IzDTpsEyd02/5sliVHoLmZdGnpybneV0u7U=";
> +    sha256 = "sha256-5BYOvOMb5cPn9AWVN9G1h1PIHhUuCh1WeeWG/QSbtzU=";



Now there is a sha mismatch again and the app does not build (due to the switch to a tag).
I'd suggest replace the 2 pushed commits with just one that will:

-  update coreclr-version to `v7.0.4`
-  change its sha to `sha256-gPl9sfn3eL3AUli1gdPizDK4lciTJ1ImBcics5BA63M=`

And then we'll be ok.
