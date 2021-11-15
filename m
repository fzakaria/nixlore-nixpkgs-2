From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marktext: 0.16.2 -> 0.16.3
Date: Mon, 15 Nov 2021 16:39:07 +0000
Message-ID: <145754.rc749498921@nixpkgs.nixlore.dev>
In-Reply-To: <145754.patch.40e650fa3d1e@nixpkgs.nixlore.dev>
References: <145754@nixpkgs.nixlore.dev> <145754.patch.40e650fa3d1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145754#discussion_r749498921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/marktext/default.nix b/pkgs/applications/misc/marktext/default.nix
> @@ -2,16 +2,21 @@
>  
>  let
>    pname = "marktext";
> -  version = "v0.16.2";
> -in
> -appimageTools.wrapType2 rec {
> +  version = "v0.16.3";
>    name = "${pname}-${version}-binary";

```suggestion
  version = "v0.16.3";
```
all appimage things now support pname+version.
