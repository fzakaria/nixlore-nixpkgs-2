From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_agate:_3.0.3_=E2=86=92_3.1.0?=
Date: Tue, 08 Jun 2021 08:42:37 +0000
Message-ID: <126175.c856580348@nixpkgs.nixlore.dev>
In-Reply-To: <126175@nixpkgs.nixlore.dev>
References: <126175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126175#issuecomment-856580348
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126175` at 9520e772 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- agate

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`checkFlags` cannot contain spaces, please use `checkFlagsArray` in Bash.

Near pkgs/servers/gemini/agate/default.nix:18:3:
```
   |
18 |   checkFlags = [
   |   ^
```
--------

Result of `nixpkgs-review pr 126175` at 9520e772 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- agate

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`checkFlags` cannot contain spaces, please use `checkFlagsArray` in Bash.

Near pkgs/servers/gemini/agate/default.nix:18:3:
```
   |
18 |   checkFlags = [
   |   ^
```
