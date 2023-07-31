From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lemurs: init at 0.3.1
Date: Mon, 31 Jul 2023 08:00:07 +0000
Message-ID: <246287.rc1278923181@nixpkgs.nixlore.dev>
In-Reply-To: <246287.patch.bc39d2907696@nixpkgs.nixlore.dev>
References: <246287@nixpkgs.nixlore.dev> <246287.patch.bc39d2907696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246287#discussion_r1278923181
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34967,6 +34967,8 @@ with pkgs;
>  
>    insync = callPackage ../applications/networking/insync { };
>  
> +  lemurs = callPackage ../applications/display-managers/lemurs {};

```suggestion
  lemurs = callPackage ../applications/display-managers/lemurs { };
```
