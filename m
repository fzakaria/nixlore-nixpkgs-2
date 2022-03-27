From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alan: init at 3.0beta8
Date: Sun, 27 Mar 2022 09:54:06 +0000
Message-ID: <164982.rc835881443@nixpkgs.nixlore.dev>
In-Reply-To: <164982.r922428864@nixpkgs.nixlore.dev>
References: <164982@nixpkgs.nixlore.dev> <164982.r922428864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164982#discussion_r835881443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/alan2/default.nix b/pkgs/development/compilers/alan2/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +let
> +  pname = "alan2";
> +  version = "2.8.7";
> +
> +in stdenv.mkDerivation {
> +
> +  name = "${pname}-${version}";
> +  inherit pname version;

```suggestion
stdenv.mkDerivation rec {
  pname = "alan2";
  version = "2.8.7";
```
