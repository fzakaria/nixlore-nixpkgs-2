From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navi: 2.16.0 -> 2.17.0
Date: Sat, 25 Sep 2021 11:55:28 +0000
Message-ID: <139421.c927110443@nixpkgs.nixlore.dev>
In-Reply-To: <139421@nixpkgs.nixlore.dev>
References: <139421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139421#issuecomment-927110443
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139421` at 9edd42a0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- navi

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`checkFlags` cannot contain spaces, please use `checkFlagsArray` in Bash.

Near pkgs/applications/misc/navi/default.nix:26:3:
```
   |
26 |   checkFlags = [
   |   ^
```
--------

Result of `nixpkgs-review pr 139421` at b6678803 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- navi
