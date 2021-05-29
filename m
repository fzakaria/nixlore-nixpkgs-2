From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-21.05] discourse: 2.6.5 -> 2.7.0
Date: Sat, 29 May 2021 01:24:47 +0000
Message-ID: <124820.c850744788@nixpkgs.nixlore.dev>
In-Reply-To: <124820@nixpkgs.nixlore.dev>
References: <124820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124820#issuecomment-850744788
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124820` at 8af9b646 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- discourse
- nixos-install-tools

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bundler is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/web-apps/discourse/default.nix:178:5:
```
    |
178 |     buildInputs = [
    |     ^
```
--------

Result of `nixpkgs-review pr 124820` at 8af9b646 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- discourse
- nixos-install-tools
