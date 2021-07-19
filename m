From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwuzla: init at unstable-2021-07-01
Date: Mon, 19 Jul 2021 21:20:33 +0000
Message-ID: <130663.c882868485@nixpkgs.nixlore.dev>
In-Reply-To: <130663@nixpkgs.nixlore.dev>
References: <130663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130663#issuecomment-882868485
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130663` at 38ea87ee run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- bitwuzla
- cadical

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/science/logic/bitwuzla/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
