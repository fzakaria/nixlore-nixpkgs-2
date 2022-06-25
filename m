From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kde/plasma: 5.25.0 -> 5.25.1
Date: Sat, 25 Jun 2022 20:57:53 +0000
Message-ID: <178500.rc906723555@nixpkgs.nixlore.dev>
In-Reply-To: <178500.patch.83c44f79272f@nixpkgs.nixlore.dev>
References: <178500@nixpkgs.nixlore.dev> <178500.patch.83c44f79272f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178500#discussion_r906723555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix b/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix
> @@ -12,13 +12,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "kde-rounded-corners";
> -  version = "0.1.1";
> +  version = "20220617-g015ef5c";

```suggestion
  version = "unstable-2022-06-17";
```
