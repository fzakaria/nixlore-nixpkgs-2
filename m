From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: Pull in the mime-types database
Date: Sun, 21 Feb 2021 14:12:25 +0000
Message-ID: <113908.c782864435@nixpkgs.nixlore.dev>
In-Reply-To: <113908@nixpkgs.nixlore.dev>
References: <113908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113908#issuecomment-782864435
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh This is the patch I mentioned just earlier; I'm currently trying to do the required testing, but rebuilding everything involved is proving difficult.

PS: There seems to be unrelated breakage, when I try to evaluate the updated derivations:
```
$ nix-shell -I nixpkgs=${CWD} -p python39
error: anonymous function at /home/nicoo/dev/nix/nixpkgs/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'meta', at /home/nicoo/dev/nix/nixpkgs/pkgs/build-support/fetchzip/default.nix:17:2
(use '--show-trace' to show detailed location information)
```
