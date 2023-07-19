From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minipro-updater: init at unstable-2022-03-04
Date: Wed, 19 Jul 2023 12:37:41 +0000
Message-ID: <244215.rc1268014325@nixpkgs.nixlore.dev>
In-Reply-To: <244215.patch.1cdfab1e9582@nixpkgs.nixlore.dev>
References: <244215@nixpkgs.nixlore.dev> <244215.patch.1cdfab1e9582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244215#discussion_r1268014325
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/minipro-updater/default.nix b/pkgs/tools/misc/minipro-updater/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, qmake
> +, wrapQtAppsHook
> +, libusb1
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "minipro-updater";
> +  version = "2022-03-04";

```suggestion
  version = "unstable-2022-03-04";
```
