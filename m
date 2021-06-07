From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmt: 6.1.1 -> 6.2.0
Date: Mon, 07 Jun 2021 03:33:27 +0000
Message-ID: <126037.c855550511@nixpkgs.nixlore.dev>
In-Reply-To: <126037@nixpkgs.nixlore.dev>
References: <126037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126037#issuecomment-855550511
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126037` at 91a67c5c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- gmt
- python38Packages.pygmt
- python39Packages.pygmt

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`cmakeFlags` cannot contain spaces, please use `cmakeFlagsArray` in Bash.

Near pkgs/applications/gis/gmt/default.nix:34:3:
```
   |
34 |   cmakeFlags = [
   |   ^
```
