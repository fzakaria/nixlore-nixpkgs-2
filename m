From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: pre20201102_550e11f -> pre20201118_79aa7d9
Date: Fri, 20 Nov 2020 10:12:04 +0000
Message-ID: <104289.rc527587492@nixpkgs.nixlore.dev>
In-Reply-To: <104289.patch.4dd5da0ad0ef@nixpkgs.nixlore.dev>
References: <104289@nixpkgs.nixlore.dev> <104289.patch.4dd5da0ad0ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104289#discussion_r527587492
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -199,13 +199,13 @@ in rec {
>  
>    nixUnstable = lib.lowPrio (callPackage common rec {
>      name = "nix-2.4${suffix}";
> -    suffix = "pre20201102_550e11f";
> +    suffix = "pre20201119_79aa7d9";

```suggestion
    suffix = "pre20201118_79aa7d9";
```
