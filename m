From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Wed, 02 Feb 2022 13:30:43 +0000
Message-ID: <141883.rc797608081@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r797608081
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qt6ct/default.nix b/pkgs/tools/misc/qt6ct/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, qttools
> +, cmake
> +, wrapQtAppsHook
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "qt6ct";
> +  version = "2021-12-22";

```suggestion
  version = "unstable-2021-12-22";
```
