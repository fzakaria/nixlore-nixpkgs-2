From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frida-tools: init at 12.1.2
Date: Wed, 17 May 2023 04:45:46 +0000
Message-ID: <231229.rc1195924913@nixpkgs.nixlore.dev>
In-Reply-To: <231229.rc1195072821@nixpkgs.nixlore.dev>
References: <231229@nixpkgs.nixlore.dev> <231229.rc1195072821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231229#discussion_r1195924913
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  namePypi = "frida";
> +
> +  devkit = fetchurl {
> +    url = "https://github.com/frida/frida/releases/download/${version}/frida-core-devkit-${version}-linux-${stdenv.hostPlatform.linuxArch}.tar.xz";
> +    hash = "sha256-yNXNqv8eCbpdQKFShpAh6rUCEuItrOSNNLOjESimPdk=";
> +  };
> +in
> +  pkgs.python3Packages.buildPythonPackage rec {

woops. Fixed.
