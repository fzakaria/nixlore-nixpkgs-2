From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Wed, 23 Mar 2022 02:01:08 +0000
Message-ID: <165297.rc832772451@nixpkgs.nixlore.dev>
In-Reply-To: <165297.patch.3bc519625207@nixpkgs.nixlore.dev>
References: <165297@nixpkgs.nixlore.dev> <165297.patch.3bc519625207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165297#discussion_r832772451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/fricas/default.nix b/pkgs/applications/science/math/fricas/default.nix
> @@ -1,14 +1,11 @@
> [...]
> -let
> +stdenv.mkDerivation rec {
>    version = "1.3.7";
> -  name = "fricas-" + version;
> -in
> -stdenv.mkDerivation {
> -  inherit name;
> +  pname = "fricas";

```suggestion
  pname = "fricas";
  version = "1.3.7";
```
