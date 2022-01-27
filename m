From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Thu, 27 Jan 2022 13:49:22 +0000
Message-ID: <156746.rc793621954@nixpkgs.nixlore.dev>
In-Reply-To: <156746.patch.a4cf5b79fd31@nixpkgs.nixlore.dev>
References: <156746@nixpkgs.nixlore.dev> <156746.patch.a4cf5b79fd31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156746#discussion_r793621954
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/selenium/selendroid/default.nix b/pkgs/development/tools/selenium/selendroid/default.nix
> @@ -18,7 +18,7 @@ let
>  in
>  stdenv.mkDerivation {
>  
> -  inherit name;
> +  inherit pname;
>    inherit version;

```suggestion
  inherit pname version;
```
