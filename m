From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hime: unstable-2020-06-27 -> 0.9.11
Date: Sun, 06 Jun 2021 01:34:52 +0000
Message-ID: <125888.c855321515@nixpkgs.nixlore.dev>
In-Reply-To: <125888@nixpkgs.nixlore.dev>
References: <125888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125888#issuecomment-855321515
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125888` at d6c4c644 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hime

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/tools/inputmethods/hime/default.nix:19:3:
```
   |
19 |   name = "hime";
   |   ^
```
Near pkgs/tools/inputmethods/hime/default.nix:20:3:
```
   |
20 |   version = "0.9.11";
   |   ^
```
--------

Result of `nixpkgs-review pr 125888` at 254f8412 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hime
