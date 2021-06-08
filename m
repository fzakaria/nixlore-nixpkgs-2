From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickjs: 2020-11-08 -> 2021-03-27, edbrowse: 3.7.7 -> 3.8.0
Date: Tue, 08 Jun 2021 01:36:48 +0000
Message-ID: <126140.c856372474@nixpkgs.nixlore.dev>
In-Reply-To: <126140@nixpkgs.nixlore.dev>
References: <126140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126140#issuecomment-856372474
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126140` at 23d473d5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- edbrowse
- quickjs

--------

Result of `nixpkgs-review pr 126140` at 23d473d5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- edbrowse
- quickjs

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`makeFlags` cannot contain spaces, please use `makeFlagsArray` in Bash.

Near pkgs/applications/editors/edbrowse/default.nix:55:3:
```
   |
55 |   makeFlags = [
   |   ^
```
