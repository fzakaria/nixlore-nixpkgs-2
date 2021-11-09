From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Tue, 09 Nov 2021 11:17:27 +0000
Message-ID: <143525.rc745518630@nixpkgs.nixlore.dev>
In-Reply-To: <143525.rc739281183@nixpkgs.nixlore.dev>
References: <143525@nixpkgs.nixlore.dev> <143525.rc739281183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525#discussion_r745518630
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/bin.nix b/pkgs/development/python-modules/torchaudio/bin.nix
> @@ -0,0 +1,59 @@
> [...]
> +  unsupported = throw "Unsupported system";
> +  version = "0.10.0";
> +in buildPythonPackage {
> +  inherit version;
> +
> +  pname = "torchaudio";
> +
> +  format = "wheel";

I think they are free, but not on hydra, so build-time is long.
https://github.com/pytorch/pytorch/blob/master/LICENSE

> If they are releases as binaries the sources are also release, right?

Right.
