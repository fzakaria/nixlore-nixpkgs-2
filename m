From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-16_x: 16.5.0 -> 16.6.1
Date: Mon, 09 Aug 2021 13:48:33 +0000
Message-ID: <133232.c895238220@nixpkgs.nixlore.dev>
In-Reply-To: <133232@nixpkgs.nixlore.dev>
References: <133232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133232#issuecomment-895238220
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133232` at 59a3000e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- lumo
- nodejs-slim-16_x (nodejs-slim_latest)

  1 package built successfully:

- nodejs-16_x (nodejs_latest)

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/web/nodejs/v16.nix:13:47:
```
   |
13 |     patches = lib.optionals stdenv.isDarwin [ ./disable-darwin-v8-system-instrumentation.patch ];
   |                                               ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/web/nodejs/nodejs.nix:48:5:
```
   |
48 |     name = "${baseName}-${version}";
   |     ^
```
Near pkgs/development/web/nodejs/nodejs.nix:46:12:
```
   |
46 |     inherit version;
   |            ^
```
