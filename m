From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdcat: 0.23.0 -> 0.23.1
Date: Fri, 16 Jul 2021 00:34:27 +0000
Message-ID: <130323.c881094193@nixpkgs.nixlore.dev>
In-Reply-To: <130323@nixpkgs.nixlore.dev>
References: <130323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130323#issuecomment-881094193
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130323` at 3a3324a6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mdcat

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`checkFlags` cannot contain spaces, please use `checkFlagsArray` in Bash.

Near pkgs/tools/text/mdcat/default.nix:32:3:
```
   |
32 |   checkFlags = [
   |   ^
```
