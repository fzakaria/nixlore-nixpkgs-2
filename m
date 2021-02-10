From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blockbench-electron: init at 3.7.5
Date: Wed, 10 Feb 2021 22:31:53 +0000
Message-ID: <112679.rc574125059@nixpkgs.nixlore.dev>
In-Reply-To: <112679.patch.c48b1b395655@nixpkgs.nixlore.dev>
References: <112679@nixpkgs.nixlore.dev> <112679.patch.c48b1b395655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112679#discussion_r574125059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/blockbench-electron/default.nix b/pkgs/applications/graphics/blockbench-electron/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "blockbench-electron";
> +  version = "3.7.5";
> +
> +  src = fetchurl {
> +    url =
> +      "https://github.com/JannisX11/blockbench/releases/download/v3.7.5/Blockbench_3.7.5.AppImage";

```suggestion
    url = "https://github.com/JannisX11/blockbench/releases/download/v${version}/Blockbench_${version}.AppImage";
```
