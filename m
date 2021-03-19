From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm-ostree: 2021.2 -> 2021.3
Date: Fri, 19 Mar 2021 22:32:06 +0000
Message-ID: <116966.c803171017@nixpkgs.nixlore.dev>
In-Reply-To: <116966@nixpkgs.nixlore.dev>
References: <116966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116966#issuecomment-803171017
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116966` at 6a1c01fa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rpm-ostree <https://gist.github.com/91bd37e3a9f964949cb467e030c423ee>

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

rpm is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/rpm-ostree/default.nix:71:3:
```
   |
71 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/rpm-ostree/default.nix:71:3:
```
   |
71 |   buildInputs = [
   |   ^
```
