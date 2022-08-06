From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcoro: 0.4.0 -> 0.6.0
Date: Sat, 06 Aug 2022 12:31:29 +0000
Message-ID: <185191.rc939523549@nixpkgs.nixlore.dev>
In-Reply-To: <185191.patch.04f2d84e11a8@nixpkgs.nixlore.dev>
References: <185191@nixpkgs.nixlore.dev> <185191.patch.04f2d84e11a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185191#discussion_r939523549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qcoro/default.nix b/pkgs/development/libraries/qcoro/default.nix
> @@ -2,29 +2,33 @@
> [...]
>  , cmake
> +, gcc11
>  , libpthreadstubs
>  , qtbase
> +, qtwebsockets
>  }:
>  
>  mkDerivation rec {

```suggestion
stdenv.mkDerivation rec {
```
