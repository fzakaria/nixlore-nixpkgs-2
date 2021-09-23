From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eccodes: 2.12.5 -> 2.23.0
Date: Thu, 23 Sep 2021 14:18:37 +0000
Message-ID: <138706.rc714845166@nixpkgs.nixlore.dev>
In-Reply-To: <138706.patch.ce598b2dd104@nixpkgs.nixlore.dev>
References: <138706@nixpkgs.nixlore.dev> <138706.patch.ce598b2dd104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138706#discussion_r714845166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eccodes/default.nix b/pkgs/development/libraries/eccodes/default.nix
> @@ -1,39 +1,52 @@
> [...]
> +, pythonPackages
>  , enablePosixThreads ? false
> -, enableOpenMPThreads ? false}:
> +, enableOpenMPThreads ? false
> +}:
> +
>  with lib;
>  stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation rec {
```
