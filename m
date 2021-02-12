From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.astroid: 2.4.2 -> 2.5.0
Date: Fri, 12 Feb 2021 15:03:45 +0000
Message-ID: <112908.rc575287654@nixpkgs.nixlore.dev>
In-Reply-To: <112908.rc575285717@nixpkgs.nixlore.dev>
References: <112908@nixpkgs.nixlore.dev> <112908.rc575285717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112908#discussion_r575287654
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astroid/default.nix b/pkgs/development/python-modules/astroid/default.nix
> @@ -23,7 +56,9 @@ buildPythonPackage rec {
>      ++ lib.optional (pythonOlder "3.5") typing
>      ++ lib.optional (!isPyPy) typed-ast;

In fact we only need it < 3.8.
