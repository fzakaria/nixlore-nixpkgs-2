From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnfs: allow building with pthread support
Date: Tue, 08 Nov 2022 11:48:13 +0000
Message-ID: <194443.rc1016514454@nixpkgs.nixlore.dev>
In-Reply-To: <194443@nixpkgs.nixlore.dev>
References: <194443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194443#discussion_r1016514454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20406,6 +20406,10 @@ with pkgs;
>  
>    libnfs = callPackage ../development/libraries/libnfs { };
>  
> +  libnfs-pthread = callPackage ../development/libraries/libnfs {
> +    enableMultithreading = true;
> +  };

```suggestion
  libnfs-pthread = callPackage ../development/libraries/libnfs { };
```
