From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alan: init at 3.0beta8
Date: Sun, 27 Mar 2022 09:52:04 +0000
Message-ID: <164982.rc835881240@nixpkgs.nixlore.dev>
In-Reply-To: <164982.patch.5d6f12dbcf73@nixpkgs.nixlore.dev>
References: <164982@nixpkgs.nixlore.dev> <164982.patch.5d6f12dbcf73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164982#discussion_r835881240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/alan/default.nix b/pkgs/development/compilers/alan/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +let
> +  pname = "alan";
> +  version = "3.0beta8";
> +
> +in stdenv.mkDerivation {
> +
> +  name = "${pname}-${version}";
> +  inherit pname version;

```suggestion
stdenv.mkDerivation rec {
  pname = "alan";
  version = "3.0beta8";
```
