From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: add elfutils.dev to build the perfparse plugin
Date: Wed, 29 Sep 2021 20:59:00 +0000
Message-ID: <139938.rc718880487@nixpkgs.nixlore.dev>
In-Reply-To: <139938.rc718877280@nixpkgs.nixlore.dev>
References: <139938@nixpkgs.nixlore.dev> <139938.rc718877280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139938#discussion_r718880487
X-GitHub-Login: Artturin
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

Didn't work because the default has the binaries
