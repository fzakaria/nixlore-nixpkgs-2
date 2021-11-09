From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Tue, 09 Nov 2021 19:53:34 +0000
Message-ID: <143525.rc745962996@nixpkgs.nixlore.dev>
In-Reply-To: <143525.rc744545870@nixpkgs.nixlore.dev>
References: <143525@nixpkgs.nixlore.dev> <143525.rc744545870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525#discussion_r745962996
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/bin.nix b/pkgs/development/python-modules/torchaudio/bin.nix
> @@ -0,0 +1,60 @@
> [...]
> +}:
> +
> +let
> +  pyVerNoDot = builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion;
> +  srcs = import ./binary-hashes.nix version;
> +  unsupported = throw "Unsupported system";
> +  version = "0.10.0";
> +in buildPythonPackage {

What do you mean? Does it mean to make `binary-hashes.nix` inline?
