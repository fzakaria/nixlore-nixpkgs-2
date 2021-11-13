From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchaudio-bin: init at 0.9.1
Date: Sat, 13 Nov 2021 18:51:21 +0000
Message-ID: <139798.rc748753255@nixpkgs.nixlore.dev>
In-Reply-To: <139798.patch.a4db12d4b503@nixpkgs.nixlore.dev>
References: <139798@nixpkgs.nixlore.dev> <139798.patch.a4db12d4b503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139798#discussion_r748753255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/bin.nix b/pkgs/development/python-modules/torchaudio/bin.nix
> @@ -0,0 +1,62 @@
> [...]
> +    in fetchurl srcs;
> +
> +  disabled = ! (pythonAtLeast "3.7" && pythonOlder "3.10");
> +
> +  nativeBuildInputs = [
> +    patchelf
> +  ];
> +

```suggestion
```
That should be part of the stdenv already.
