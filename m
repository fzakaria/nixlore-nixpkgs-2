From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpi-imager: 1.6 -> 1.6.2
Date: Wed, 26 May 2021 20:51:55 +0000
Message-ID: <124538.c849109104@nixpkgs.nixlore.dev>
In-Reply-To: <124538@nixpkgs.nixlore.dev>
References: <124538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124538#issuecomment-849109104
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124538` at dae3e34c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rpi-imager

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/rpi-imager/default.nix:29:3:
```
   |
29 |   buildInputs = [
   |   ^
```
--------

Result of `nixpkgs-review pr 124538` at dae3e34c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rpi-imager
