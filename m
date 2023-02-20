From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 20 Feb 2023 16:10:49 +0000
Message-ID: <217229.rc1112135864@nixpkgs.nixlore.dev>
In-Reply-To: <217229.r1306061390@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev> <217229.r1306061390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1112135864
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/default.nix b/pkgs/development/tools/zigmod/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +      cp -r ${store_path}/* $dep_path
> +    '';
> +
> +  copyDeps = lib.concatMapStrings copyDep deps;
> +in
> +stdenv.mkDerivation rec {
> +  pname = "zigmod";
> +  version = "r83";

```suggestion
  version = "83";
```
