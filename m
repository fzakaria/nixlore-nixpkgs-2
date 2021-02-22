From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 5.0.4 -> 5.1.1
Date: Mon, 22 Feb 2021 17:11:58 +0000
Message-ID: <114014.rc580426553@nixpkgs.nixlore.dev>
In-Reply-To: <114014.patch.1c14c4e9aa38@nixpkgs.nixlore.dev>
References: <114014@nixpkgs.nixlore.dev> <114014.patch.1c14c4e9aa38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114014#discussion_r580426553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/platformio/core.nix b/pkgs/development/arduino/platformio/core.nix
> @@ -1,9 +1,26 @@
>  { stdenv, lib, buildPythonApplication, fetchpatch
> -, bottle, click, colorama, semantic-version
> -, lockfile, pyserial, requests
> -, tabulate, pyelftools, marshmallow
> -, pytest, tox, jsondiff
> -, git, spdx-license-list-data
> +
> +, bottle

```suggestion
, bottle
```
