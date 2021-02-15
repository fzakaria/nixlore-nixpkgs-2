From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: 0.38.1 -> 0.38.3
Date: Mon, 15 Feb 2021 23:01:19 +0000
Message-ID: <113234.c779484361@nixpkgs.nixlore.dev>
In-Reply-To: <113234@nixpkgs.nixlore.dev>
References: <113234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113234#issuecomment-779484361
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113234` at ecad01f6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- pony-corral <https://gist.github.com/094f0201a3a753bde63ba53c7fc56094>
- pony-stable <https://gist.github.com/7dd217e74455dbd7aa4131675b17cb6c>
- ponyc <https://gist.github.com/3db34c14d9074339416f2e1a29f10072>

  2 suggestions:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/compilers/ponyc/default.nix:27:11:
```
   |
27 |     url = https://github.com/google/benchmark/archive/v1.5.0.tar.gz;
   |           ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/compilers/ponyc/default.nix:42:15:
```
   |
42 |         url = https://github.com/google/googletest/archive/release-1.8.1.tar.gz;
   |               ^
```
