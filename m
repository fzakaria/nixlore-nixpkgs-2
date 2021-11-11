From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchaudio-bin: init at 0.9.1
Date: Thu, 11 Nov 2021 16:53:05 +0000
Message-ID: <139798.rc747664244@nixpkgs.nixlore.dev>
In-Reply-To: <139798.patch.a4db12d4b503@nixpkgs.nixlore.dev>
References: <139798@nixpkgs.nixlore.dev> <139798.patch.a4db12d4b503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139798#discussion_r747664244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/bin.nix b/pkgs/development/python-modules/torchaudio/bin.nix
> @@ -0,0 +1,57 @@
> [...]
> +  unsupported = throw "Unsupported system";
> +  version = "0.9.1";
> +in buildPythonPackage {
> +  inherit version;
> +
> +  pname = "torchaudio";
> +
> +  format = "wheel";

```suggestion
  pname = "torchaudio";
  inherit version;
  format = "wheel";
```
