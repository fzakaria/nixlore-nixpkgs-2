From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.typer: disable completion tests on all platforms
Date: Sat, 06 Aug 2022 22:39:37 +0000
Message-ID: <175034.c1207293004@nixpkgs.nixlore.dev>
In-Reply-To: <175034@nixpkgs.nixlore.dev>
References: <175034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175034#issuecomment-1207293004
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fails to evaluate once merged on top of master:

```
error: undefined variable 'stdenv'

       at /home/pbsds/.cache/nixpkgs-review/pr-175034/nixpkgs/pkgs/development/python-modules/typer/default.nix:53:23:

           52|     "test_install_completion"
           53|   ] ++ lib.optionals (stdenv.isLinux && stdenv.isAarch64) [
             |                       ^
           54|     "test_install_completion"
```
Please rebase it
