From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retry: init at 1.04
Date: Mon, 17 May 2021 22:37:32 +0000
Message-ID: <123413.c842687537@nixpkgs.nixlore.dev>
In-Reply-To: <123413@nixpkgs.nixlore.dev>
References: <123413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123413#issuecomment-842687537
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123413` at 12090998 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- retry
- tests.trivial

  4 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

automake is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/system/retry/default.nix:6:5:
```
  |
6 |     buildInputs = [ libtool automake autoconf which txt2man ];
  |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/system/retry/default.nix:6:5:
```
  |
6 |     buildInputs = [ libtool automake autoconf which txt2man ];
  |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/system/retry/default.nix:6:5:
```
  |
6 |     buildInputs = [ libtool automake autoconf which txt2man ];
  |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

autoconf is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/system/retry/default.nix:6:5:
```
  |
6 |     buildInputs = [ libtool automake autoconf which txt2man ];
  |     ^
```
