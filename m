From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:57:36 +0000
Message-ID: <108366.rc607380990@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.34aee76c4cce@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.34aee76c4cce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607380990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/cmake-extras/default.nix b/pkgs/desktops/lomiri/cmake-extras/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    cp ${gtestCMake} src/GMock/GMockConfig.cmake
> +  '';
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  propagatedBuildInputs = [ pkg-config gmock lcov gcovr doxygen graphviz ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
