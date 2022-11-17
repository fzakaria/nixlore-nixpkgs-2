From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hickle: 4.0.4 -> 5.0.2; unbreak
Date: Thu, 17 Nov 2022 22:42:05 +0000
Message-ID: <189209.rc1025808297@nixpkgs.nixlore.dev>
In-Reply-To: <189209.rc1025138118@nixpkgs.nixlore.dev>
References: <189209@nixpkgs.nixlore.dev> <189209.rc1025138118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189209#discussion_r1025808297
X-GitHub-Login: SuperSandro2000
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

How did this evaluate on ofborg!?
