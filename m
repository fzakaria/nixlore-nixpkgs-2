From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: 3.0pre20201020_e0ca98c -> 2.4pre20201102_550e11f
Date: Mon, 02 Nov 2020 21:41:13 +0000
Message-ID: <102532.rc516270503@nixpkgs.nixlore.dev>
In-Reply-To: <102532.patch.f4f9f307a458@nixpkgs.nixlore.dev>
References: <102532@nixpkgs.nixlore.dev> <102532.patch.f4f9f307a458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102532#discussion_r516270503
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -32,16 +32,17 @@ common =
>        inherit name src;
>        version = lib.getVersion name;
>  
> -      is30 = lib.versionAtLeast version "3.0pre";
> -      isExactly30 = lib.versionAtLeast version "2.3" && lib.versionOlder version "3.0";
> +

```suggestion
```
