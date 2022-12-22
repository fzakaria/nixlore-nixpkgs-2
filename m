From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interpreters/lua: replace sourceVersion with lib.versions
Date: Thu, 22 Dec 2022 02:15:58 +0000
Message-ID: <206807.rc1055019748@nixpkgs.nixlore.dev>
In-Reply-To: <206807.patch.b37488002700@nixpkgs.nixlore.dev>
References: <206807@nixpkgs.nixlore.dev> <206807.patch.b37488002700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206807#discussion_r1055019748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/2.0.nix b/pkgs/development/interpreters/luajit/2.0.nix
> @@ -1,13 +1,17 @@
> [...]
>  callPackage ./default.nix {
> -  sourceVersion = { major = "2"; minor = "0"; patch = "5"; };
> -  inherit self passthruFun;
>    version = "2.0.5-2022-09-13";
> -  rev = "46e62cd963a426e83a60f691dcbbeb742c7b3ba2";
> -  isStable = true;
> -  hash = "sha256-/XR9+6NjXs2TrUVKJNkH2h970BkDNFqMDJTWcy/bswU=";
> +  src = fetchFromGitHub {

```suggestion
  isStable = true;
  src = fetchFromGitHub {
```
