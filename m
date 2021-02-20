From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goreleaser: 0.155.2 -> 0.157.0
Date: Sat, 20 Feb 2021 22:32:18 +0000
Message-ID: <113837.c782759446@nixpkgs.nixlore.dev>
In-Reply-To: <113837@nixpkgs.nixlore.dev>
References: <113837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113837#issuecomment-782759446
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113837` at 80f91ac2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- goreleaser <https://gist.github.com/2b6f787b51a61dbc4dbb8e96219e8fe1>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/misc/goreleaser/default.nix:16:3:
```
   |
16 |   buildFlagsArray = [
   |   ^
```
