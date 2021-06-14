From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueberry: 1.4.2 -> 1.4.3
Date: Mon, 14 Jun 2021 18:04:55 +0000
Message-ID: <126858.c860883733@nixpkgs.nixlore.dev>
In-Reply-To: <126858@nixpkgs.nixlore.dev>
References: <126858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126858#issuecomment-860883733
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126858` at cd532ef5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- blueberry

  2 suggestions:

- warning: unused-argument

Unused argument: `intltool`.
Near pkgs/tools/bluetooth/blueberry/default.nix:8:3:
```
  |
8 | , intltool
  |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/bluetooth/blueberry/default.nix:32:3:
```
   |
32 |   buildInputs = [
   |   ^
```
--------

Result of `nixpkgs-review pr 126858` at cd532ef5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- blueberry
