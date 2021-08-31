From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flawfinder: 2.0.18 -> 2.0.19
Date: Tue, 31 Aug 2021 00:13:26 +0000
Message-ID: <136204.c908794615@nixpkgs.nixlore.dev>
In-Reply-To: <136204@nixpkgs.nixlore.dev>
References: <136204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136204#issuecomment-908794615
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136204` at 4040c1f2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- flawfinder

  1 suggestion:

- warning: unused-argument

Unused argument: `installShellFiles`.
Near pkgs/development/tools/flawfinder/default.nix:3:3:
```
  |
3 | , installShellFiles
  |   ^
```
--------

Result of `nixpkgs-review pr 136204` at 6cdb2092 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- flawfinder
