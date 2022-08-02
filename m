From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_kmymoney:_5.1.1_=E2=86=92_5.1.3?=
Date: Tue, 02 Aug 2022 22:02:09 +0000
Message-ID: <183973.rc936062541@nixpkgs.nixlore.dev>
In-Reply-To: <183973.rc936035556@nixpkgs.nixlore.dev>
References: <183973@nixpkgs.nixlore.dev> <183973.rc936035556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183973#discussion_r936062541
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kmymoney/default.nix b/pkgs/applications/office/kmymoney/default.nix
> @@ -38,20 +40,20 @@ stdenv.mkDerivation rec {
> [...]
> -  weboobPythonPath = [ python3Packages.weboob ];
> +  woobPythonPath = [ python3Packages.woob ];
>  
> -  postInstall = ''
> -    buildPythonPath "$weboobPythonPath"
> -    patchPythonScript "$out/share/kmymoney/weboob/kmymoneyweboob.py"
> +  postPatch = ''
> +    buildPythonPath "$woobPythonPath"

applied with b371f5b5416643a42bdcd7fe8cf97dd07c191206 & 1234550f536a6f72069004b1cceb80fde3d8ffdc
