From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] streamdeck-ui: 2.0.6 -> 3.0.1
Date: Thu, 07 Sep 2023 00:02:34 +0000
Message-ID: <247618.rc1317940758@nixpkgs.nixlore.dev>
In-Reply-To: <247618.patch.1df4a27001f8@nixpkgs.nixlore.dev>
References: <247618@nixpkgs.nixlore.dev> <247618.patch.1df4a27001f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247618#discussion_r1317940758
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
> @@ -35,7 +34,10 @@ llvmPackages.stdenv.mkDerivation rec {
>    buildInputs = [
>      llvmPackages.llvm
>      llvmPackages.libclang
> -    qt6.qtbase
> +    python.pkgs.qt6.qtbase
> +    python.pkgs.ninja-python

```suggestion
    python.pkgs.ninja
```
