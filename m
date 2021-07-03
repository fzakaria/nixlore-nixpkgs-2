From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _3proxy: 0.9.3 -> 0.9.4
Date: Sat, 03 Jul 2021 07:27:58 +0000
Message-ID: <129066.c873362235@nixpkgs.nixlore.dev>
In-Reply-To: <129066@nixpkgs.nixlore.dev>
References: <129066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129066#issuecomment-873362235
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129066` at b438e591 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- _3proxy

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`makeFlags` cannot contain spaces, please use `makeFlagsArray` in Bash.

Near pkgs/applications/networking/3proxy/default.nix:14:3:
```
   |
14 |   makeFlags = [
   |   ^
```
--------

Result of `nixpkgs-review pr 129066` at b438e591 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- _3proxy

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`makeFlags` cannot contain spaces, please use `makeFlagsArray` in Bash.

Near pkgs/applications/networking/3proxy/default.nix:14:3:
```
   |
14 |   makeFlags = [
   |   ^
```
