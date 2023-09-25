From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: 520 -> 544, init python3Packages.pillow-heif
Date: Mon, 25 Sep 2023 13:52:29 +0000
Message-ID: <243364.rc1335923206@nixpkgs.nixlore.dev>
In-Reply-To: <243364.patch.cc4b9a7d25ab@nixpkgs.nixlore.dev>
References: <243364@nixpkgs.nixlore.dev> <243364.patch.cc4b9a7d25ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243364#discussion_r1335923206
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow-heif/default.nix b/pkgs/development/python-modules/pillow-heif/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  checkInputs = [ pytest ];
> +
> +  dontUseCmakeConfigure = true;
> +
> +  pythonImportsCheck = [ "pillow_heif" ];
> +
> +  meta = {
> +    description = "Python library for working with HEIF images and plugin for Pillow.";

```suggestion
    description = "Python library for working with HEIF images and plugin for Pillow";
```
