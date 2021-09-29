From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: add elfutils.dev to build the perfparse plugin
Date: Wed, 29 Sep 2021 20:54:08 +0000
Message-ID: <139938.rc718877280@nixpkgs.nixlore.dev>
In-Reply-To: <139938.patch.f2e6a515a590@nixpkgs.nixlore.dev>
References: <139938@nixpkgs.nixlore.dev> <139938.patch.f2e6a515a590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139938#discussion_r718877280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
> @@ -28,7 +28,7 @@ mkDerivation rec {
>      sha256 = "07i045mzwbfhwj2jlijhz9xs6ay03qs5dgcw2kzlcr79a69i0h6j";
>    };
>  
> -  buildInputs = [ qtbase qtscript qtquickcontrols qtdeclarative ] ++
> +  buildInputs = [ qtbase qtscript qtquickcontrols qtdeclarative elfutils.dev ] ++

```suggestion
  buildInputs = [ qtbase qtscript qtquickcontrols qtdeclarative elfutils ] ++
```
