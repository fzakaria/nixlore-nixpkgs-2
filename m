From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hickle: 4.0.4 -> 5.0.2; unbreak
Date: Thu, 17 Nov 2022 12:40:03 +0000
Message-ID: <189209.rc1025138118@nixpkgs.nixlore.dev>
In-Reply-To: <189209.patch.6c781154aa6b@nixpkgs.nixlore.dev>
References: <189209@nixpkgs.nixlore.dev> <189209.patch.6c781154aa6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189209#discussion_r1025138118
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywick/default.nix b/pkgs/development/python-modules/pywick/default.nix
> @@ -1,16 +1,27 @@
>  { buildPythonPackage
>  , fetchFromGitHub
>  , pythonOlder
> -, pytest
> +, pytestCheckHook
> +, albumentations

there's no albumentations in nixpkgs

```
error: Function called without required argument "albumentations"
```
