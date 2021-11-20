From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwtwidgets: remove builder.sh
Date: Sat, 20 Nov 2021 21:32:21 +0000
Message-ID: <146755.rc753716763@nixpkgs.nixlore.dev>
In-Reply-To: <146755.patch.512fadbc6410@nixpkgs.nixlore.dev>
References: <146755@nixpkgs.nixlore.dev> <146755.patch.512fadbc6410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146755#discussion_r753716763
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/gwt-widgets/default.nix b/pkgs/development/libraries/java/gwt-widgets/default.nix
> @@ -2,13 +2,21 @@
>  
>  stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation rec {
```
