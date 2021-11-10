From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] follow up to pname+version switch: libs
Date: Wed, 10 Nov 2021 20:53:36 +0000
Message-ID: <145411.rc746977316@nixpkgs.nixlore.dev>
In-Reply-To: <145411.patch.86da7c95cd2a@nixpkgs.nixlore.dev>
References: <145411@nixpkgs.nixlore.dev> <145411.patch.86da7c95cd2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145411#discussion_r746977316
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/telepathy/qt/default.nix b/pkgs/development/libraries/telepathy/qt/default.nix
> @@ -1,20 +1,28 @@
> [...]
> +, telepathy-glib
> +}:
>  
> -let
> -  inherit (python3Packages) python dbus-python;
> -in stdenv.mkDerivation rec {
> +stdenv.mkDerivation rec {
>    name = "telepathy-qt-0.9.8";

```suggestion
  pname = "telepathy-qt";
  version = "0.9.8";
```
