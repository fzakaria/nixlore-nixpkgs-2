From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cpython: add separateDebugInfo v2
Date: Sat, 20 Feb 2021 12:43:59 +0000
Message-ID: <110893.rc579652311@nixpkgs.nixlore.dev>
In-Reply-To: <110893@nixpkgs.nixlore.dev>
References: <110893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110893#discussion_r579652311
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cpython-gdb.nix b/nixos/tests/cpython-gdb.nix
> @@ -0,0 +1,32 @@
> +import ./make-test-python.nix ({ pkgs, ... }:

Is such an expensive NixOS test needed? Could this not be done in just a normal build and then added to the `passthru.tests` of the interpreters? See `pkgs/development/interpreters/python/tests.nix`
