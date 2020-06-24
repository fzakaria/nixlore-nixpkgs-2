From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mp4v2: 2.0.0 -> 4.1.3
Date: Wed, 24 Jun 2020 06:34:26 +0000
Message-ID: <91159.rc444674314@nixpkgs.nixlore.dev>
In-Reply-To: <91159.patch.c281c84a1e19@nixpkgs.nixlore.dev>
References: <91159@nixpkgs.nixlore.dev> <91159.patch.c281c84a1e19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91159#discussion_r444674314
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mp4v2/default.nix b/pkgs/development/libraries/mp4v2/default.nix
> @@ -1,39 +1,39 @@
> [...]
>  
> -  hardeningDisable = [ "format" ];
> -
>    enableParallelBuilding = true;
>  
>    meta = {
> -    description = "Abandoned library. Provides functions to read, create, and modify mp4 files";
> +    description = "Maintained fork of the abandoned library. Provides functions to read, create, and modify mp4 files";

```suggestion
    description = "Provides functions to read, create, and modify mp4 files";
```
