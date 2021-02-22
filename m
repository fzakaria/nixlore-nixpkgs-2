From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ublock-origin: Init at 1.33.2
Date: Mon, 22 Feb 2021 17:16:18 +0000
Message-ID: <113976.rc580429828@nixpkgs.nixlore.dev>
In-Reply-To: <113976.patch.933fdc3863a8@nixpkgs.nixlore.dev>
References: <113976@nixpkgs.nixlore.dev> <113976.patch.933fdc3863a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113976#discussion_r580429828
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -750,6 +750,9 @@ in
>  
>    metapixel = callPackage ../tools/graphics/metapixel { };
>  
> +  inherit (callPackages ../tools/networking/ublock-origin { })
> +    ublock-origin-chromium ublock-origin-firefox;

```suggestion
  inherit (callPackages ../tools/networking/ublock-origin { }) ublock-origin-chromium ublock-origin-firefox;
```
