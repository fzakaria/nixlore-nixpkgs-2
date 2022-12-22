From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interpreters/lua: replace sourceVersion with lib.versions
Date: Thu, 22 Dec 2022 02:35:09 +0000
Message-ID: <206807.rc1055030466@nixpkgs.nixlore.dev>
In-Reply-To: <206807.patch.b37488002700@nixpkgs.nixlore.dev>
References: <206807@nixpkgs.nixlore.dev> <206807.patch.b37488002700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206807#discussion_r1055030466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/2.1.nix b/pkgs/development/interpreters/luajit/2.1.nix
> @@ -1,9 +1,12 @@
> [...]
>  callPackage ./default.nix {
> -  sourceVersion = { major = "2"; minor = "1"; patch = "0"; };
> -  inherit self passthruFun;
>    version = "2.1.0-2022-10-04";
> -  rev = "6c4826f12c4d33b8b978004bc681eb1eef2be977";
> -  isStable = false;
> -  hash = "sha256-GMgoSVHrfIuLdk8mW9XgdemNFsAkkQR4wiGGjaAXAKg=";
> +  src = fetchFromGitHub {

```suggestion
  isStable = false;
  src = fetchFromGitHub {
```
