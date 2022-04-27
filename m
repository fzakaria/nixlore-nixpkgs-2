From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morph: 1.6.0 -> 1.7.0
Date: Wed, 27 Apr 2022 12:41:48 +0000
Message-ID: <169708.rc859749580@nixpkgs.nixlore.dev>
In-Reply-To: <169708.patch.d704edb7751e@nixpkgs.nixlore.dev>
References: <169708@nixpkgs.nixlore.dev> <169708.patch.d704edb7751e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169708#discussion_r859749580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/morph/default.nix b/pkgs/tools/package-management/morph/default.nix
> @@ -1,33 +1,33 @@
> [...]
>  
>    vendorSha256 = "08zzp0h4c4i5hk4whz06a3da7qjms6lr36596vxz0d8q0n7rspr9";
>  
> -  nativeBuildInputs = [ makeWrapper go-bindata ];
> +  nativeBuildInputs = [ makeWrapper ];
>  
>    ldflags = [
>      "-X main.version=${version}"

```suggestion
    "-X main.version=${version}"
    "-X main.assetRoot=${placeholder "lib"}"
```
