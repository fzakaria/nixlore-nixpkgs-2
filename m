From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib-ng: init at 2.0.2
Date: Wed, 31 Mar 2021 14:54:17 +0000
Message-ID: <118126.rc604970945@nixpkgs.nixlore.dev>
In-Reply-To: <118126.patch.88d445b18b4a@nixpkgs.nixlore.dev>
References: <118126@nixpkgs.nixlore.dev> <118126.patch.88d445b18b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118126#discussion_r604970945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib-ng/default.nix b/pkgs/development/libraries/zlib-ng/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, withZlibCompat ? false
> +}:
> +
> +with lib;
> +
> +stdenv.mkDerivation rec {
> +  version = "2.0.2";
> +  pname = "zlib-ng";

```suggestion
  pname = "zlib-ng";
  version = "2.0.2";
```
