From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qscreenshot: 1.0 -> unstable-2021-10-18
Date: Wed, 27 Apr 2022 15:27:31 +0000
Message-ID: <170532.rc859940487@nixpkgs.nixlore.dev>
In-Reply-To: <170532.patch.2edc76340976@nixpkgs.nixlore.dev>
References: <170532@nixpkgs.nixlore.dev> <170532.patch.2edc76340976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170532#discussion_r859940487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qscreenshot/default.nix b/pkgs/applications/graphics/qscreenshot/default.nix
> @@ -1,23 +1,34 @@
> [...]
> -    ++ lib.optional stdenv.isDarwin Carbon;
> -
> -  # Remove carriage returns that cause /bin/sh to abort
> -  preConfigure = ''
> -    dos2unix configure
> -    sed -i "s|lrelease-qt4|lrelease|" src/src.pro
> -  '';
> +  preConfigure = "cd qScreenshot";

```suggestion
  preConfigure = ''
    cd qScreenshot
  '';
```
