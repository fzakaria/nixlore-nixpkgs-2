From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 3.1.3 -> 3.1.4
Date: Tue, 20 Jul 2021 08:31:57 +0000
Message-ID: <130725.c883206952@nixpkgs.nixlore.dev>
In-Reply-To: <130725@nixpkgs.nixlore.dev>
References: <130725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130725#issuecomment-883206952
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130725` at 51a1bab2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- libcouchbase
- php74Extensions.couchbase
- php80Extensions.couchbase

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libcouchbase/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
