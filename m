From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: quote urls according to rfc 0045
Date: Wed, 10 Nov 2021 10:19:13 +0000
Message-ID: <145260.rc746446274@nixpkgs.nixlore.dev>
In-Reply-To: <145260.patch.4f1e3eef8f98@nixpkgs.nixlore.dev>
References: <145260@nixpkgs.nixlore.dev> <145260.patch.4f1e3eef8f98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145260#discussion_r746446274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/livedl/default.nix b/pkgs/tools/misc/livedl/default.nix
> @@ -13,7 +13,7 @@ buildGoModule rec {
>  
>    sourceRoot = "source/src";
>  
> -  vendorSha256 = sha256:g5Y1IH1U1zOOHygTzAJuBnUj+MyPe64KHTYikipt3TY=;
> +  vendorSha256 = "sha256:g5Y1IH1U1zOOHygTzAJuBnUj+MyPe64KHTYikipt3TY=";

```suggestion
  vendorSha256 = "g5Y1IH1U1zOOHygTzAJuBnUj+MyPe64KHTYikipt3TY=";
```
