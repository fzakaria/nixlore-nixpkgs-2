From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agate: 3.0.2 -> 3.0.3
Date: Tue, 25 May 2021 00:55:05 +0000
Message-ID: <124321.c847451600@nixpkgs.nixlore.dev>
In-Reply-To: <124321@nixpkgs.nixlore.dev>
References: <124321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124321#issuecomment-847451600
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124321` at 1801e0e1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 124321` at 1801e0e1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
