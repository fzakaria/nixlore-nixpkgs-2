From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goreleaser: 0.155.1 -> 0.155.2
Date: Fri, 12 Feb 2021 13:19:05 +0000
Message-ID: <112899.c778190613@nixpkgs.nixlore.dev>
In-Reply-To: <112899@nixpkgs.nixlore.dev>
References: <112899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112899#issuecomment-778190613
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112899` at 66e45525 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- goreleaser <https://gist.github.com/9493539ad999450882d3d985724adb76>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/misc/goreleaser/default.nix:16:3:
```
   |
16 |   buildFlagsArray = [
   |   ^
```
