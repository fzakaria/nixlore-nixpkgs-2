From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alfis: init at 0.6.5
Date: Thu, 08 Jul 2021 01:24:38 +0000
Message-ID: <129563.c876045316@nixpkgs.nixlore.dev>
In-Reply-To: <129563@nixpkgs.nixlore.dev>
References: <129563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129563#issuecomment-876045316
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129563` at 0de9d875 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- alfis
- alfis-nogui

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`checkFlags` cannot contain spaces, please use `checkFlagsArray` in Bash.

Near pkgs/applications/blockchains/alfis/default.nix:24:3:
```
   |
24 |   checkFlags = [
   |   ^
```
--------

Result of `nixpkgs-review pr 129563` at 0de9d875 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- alfis

  1 package built successfully:

- alfis-nogui

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`checkFlags` cannot contain spaces, please use `checkFlagsArray` in Bash.

Near pkgs/applications/blockchains/alfis/default.nix:24:3:
```
   |
24 |   checkFlags = [
   |   ^
```
