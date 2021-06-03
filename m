From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-16_x: 16.2.0 -> 16.3.0
Date: Thu, 03 Jun 2021 07:05:06 +0000
Message-ID: <125459.c853628370@nixpkgs.nixlore.dev>
In-Reply-To: <125459@nixpkgs.nixlore.dev>
References: <125459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125459#issuecomment-853628370
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125459` at 969eb59f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- lumo
- nodejs-slim-16_x (nodejs-slim_latest)

  1 package built successfully:

- nodejs-16_x (nodejs_latest)

  1 suggestion:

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
