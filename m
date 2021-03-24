From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mill: 0.9.3 -> 0.9.5
Date: Wed, 24 Mar 2021 06:13:23 +0000
Message-ID: <117386.rc600199384@nixpkgs.nixlore.dev>
In-Reply-To: <117386.patch.2b2f6cf361fb@nixpkgs.nixlore.dev>
References: <117386@nixpkgs.nixlore.dev> <117386.patch.2b2f6cf361fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117386#discussion_r600199384
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/mill/default.nix b/pkgs/development/tools/build-managers/mill/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "mill";
> -  version = "0.9.3";
> +  version = "0.9.5";
>  
>    src = fetchurl {
>      url = "https://github.com/lihaoyi/mill/releases/download/${version}/${version}";

Repo owner is now `com-lihaoyi`, so needs a small change:

```suggestion
    url = "https://github.com/com-lihaoyi/mill/releases/download/${version}/${version}";
```
