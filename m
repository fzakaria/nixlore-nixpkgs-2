From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Sat, 13 Nov 2021 18:52:44 +0000
Message-ID: <143525.rc748753377@nixpkgs.nixlore.dev>
In-Reply-To: <143525.patch.4d8d026e15e2@nixpkgs.nixlore.dev>
References: <143525@nixpkgs.nixlore.dev> <143525.patch.4d8d026e15e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525#discussion_r748753377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/bin.nix b/pkgs/development/python-modules/torchaudio/bin.nix
> @@ -0,0 +1,62 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  version = "0.10.0";
> +
> +  pname = "torchaudio";
> +
> +  format = "wheel";

```suggestion
  pname = "torchaudio";
  version = "0.10.0";
  format = "wheel";
```
