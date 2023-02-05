From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.deepdiff: 6.2.1 -> 6.2.3
Date: Sun, 05 Feb 2023 17:52:11 +0000
Message-ID: <214681.rc1096766622@nixpkgs.nixlore.dev>
In-Reply-To: <214681.patch.3a0046c12be4@nixpkgs.nixlore.dev>
References: <214681@nixpkgs.nixlore.dev> <214681.patch.3a0046c12be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214681#discussion_r1096766622
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepdiff/default.nix b/pkgs/development/python-modules/deepdiff/default.nix
> @@ -14,16 +15,14 @@
> [...]
>    disabled = pythonOlder "3.7";
>  
> -  src = fetchFromGitHub {
> -    owner = "seperman";
> -    repo = "deepdiff";
> -    rev = "refs/tags/${version}";
> -    hash = "sha256-AKah3A9srKm/cFWM7IiZ7JxQ8s0KTuh8VLKOymsDgnA=";
> +  src = fetchPypi {

Why not stick with `fetchFromGitHub`?
