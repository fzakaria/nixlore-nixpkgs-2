From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Sun, 03 Dec 2023 22:05:23 +0000
Message-ID: <228099.rc1413215940@nixpkgs.nixlore.dev>
In-Reply-To: <228099.rc1413049016@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.rc1413049016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1413215940
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ots-python/default.nix b/pkgs/development/python-modules/ots-python/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, substituteAll
> +, opentype-sanitizer
> +, setuptools-scm
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ots-python";

Yeah, I'm not sure if nixpkgs has any rules on conventions in this case... but my thinking was that if I can't use the project's Pypi name (`opentype-sanitizer`) then the next best option is to take the upstream project's Github name instead, hence `ots-python`.
