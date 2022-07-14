From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuhi: 0.5 -> 0.6
Date: Thu, 14 Jul 2022 23:48:44 +0000
Message-ID: <181442.rc921697818@nixpkgs.nixlore.dev>
In-Reply-To: <181442.patch.9754661cab33@nixpkgs.nixlore.dev>
References: <181442@nixpkgs.nixlore.dev> <181442.patch.9754661cab33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181442#discussion_r921697818
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuhi/default.nix b/pkgs/applications/misc/tuhi/default.nix
> @@ -13,16 +13,16 @@
>  }:
>  
>  python3Packages.buildPythonApplication rec {
> -  pname = "tuhi";
> -  version = "0.5";
> +  name = "tuhi";

This should be `pname`
```suggestion
  pname = "tuhi";
```
