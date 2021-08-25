From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.21.3+k3s1 -> 1.21.4+k3s1
Date: Wed, 25 Aug 2021 19:08:20 +0000
Message-ID: <135686.c905800082@nixpkgs.nixlore.dev>
In-Reply-To: <135686@nixpkgs.nixlore.dev>
References: <135686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135686#issuecomment-905800082
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135686` at dc65d407 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- k3s

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/cluster/k3s/default.nix:256:3:
```
    |
256 |   buildInputs = [
    |   ^
```
- warning: unused-argument

Unused argument: `git`.
Near pkgs/applications/networking/cluster/k3s/default.nix:10:3:
```
   |
10 | , git
   |   ^
```
--------

Result of `nixpkgs-review pr 135686` at 34fc789a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- k3s
