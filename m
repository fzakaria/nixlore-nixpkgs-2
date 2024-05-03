From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Fri, 03 May 2024 07:31:45 +0000
Message-ID: <153255.rc1588839006@nixpkgs.nixlore.dev>
In-Reply-To: <153255.r2037535674@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev> <153255.r2037535674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255#discussion_r1588839006
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -859,6 +859,8 @@ with pkgs;
>      writePython3 = buildPackages.writers.writePython3;
>    };
>  
> +  fake-background-webcam = callPackage ../applications/video/fake-background-webcam { };
> +

```suggestion
```
this could go in pkgs/by-name
