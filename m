From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.importlib-metadata: fix cross
Date: Tue, 22 Mar 2022 15:40:42 +0000
Message-ID: <165254.rc832349752@nixpkgs.nixlore.dev>
In-Reply-To: <165254.patch.d3cd2a2e4727@nixpkgs.nixlore.dev>
References: <165254@nixpkgs.nixlore.dev> <165254.patch.d3cd2a2e4727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165254#discussion_r832349752
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/importlib-metadata/default.nix b/pkgs/development/python-modules/importlib-metadata/default.nix
> @@ -22,6 +23,7 @@ buildPythonPackage rec {
>    };
>  
>    nativeBuildInputs = [
> +    setuptools

do you mind adding a comment.

We could also probably add this master if you did a `hostPlatform != targetPlatform` test
