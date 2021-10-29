From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Fri, 29 Oct 2021 14:26:35 +0000
Message-ID: <143525.rc739281183@nixpkgs.nixlore.dev>
In-Reply-To: <143525.patch.4d8d026e15e2@nixpkgs.nixlore.dev>
References: <143525@nixpkgs.nixlore.dev> <143525.patch.4d8d026e15e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525#discussion_r739281183
X-GitHub-Login: jonringer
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

was the sdist build attempted?

wheels are discouraged unless there is an outstanding reason to do so.
