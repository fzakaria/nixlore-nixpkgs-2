From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curlie: 1.6.7 -> 1.6.9
Date: Fri, 08 Apr 2022 00:18:27 +0000
Message-ID: <167258.rc845647609@nixpkgs.nixlore.dev>
In-Reply-To: <167258.patch.b3af29aa16c8@nixpkgs.nixlore.dev>
References: <167258@nixpkgs.nixlore.dev> <167258.patch.b3af29aa16c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167258#discussion_r845647609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curlie/default.nix b/pkgs/tools/networking/curlie/default.nix
> @@ -1,20 +1,29 @@
> [...]
>    };
>  
>    vendorSha256 = "sha256-tYZtnD7RUurhl8yccXlTIvOxybBJITM+it1ollYJ1OI=";
>  
>    doCheck = false;
>  
> +  ldflags = [
> +    "-X main.version=${version}"

```suggestion
    "-s" "-w" "-X main.version=${version}"
```
