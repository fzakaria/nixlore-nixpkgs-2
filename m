From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockle: init at 0.3.1
Date: Fri, 12 Feb 2021 14:56:43 +0000
Message-ID: <112906.c778244009@nixpkgs.nixlore.dev>
In-Reply-To: <112906@nixpkgs.nixlore.dev>
References: <112906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112906#issuecomment-778244009
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112906` at 27ac26cc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- dockle <https://gist.github.com/34ee5baf772fd3d2661247621ec9a61d>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/development/tools/dockle/default.nix:19:3:
```
   |
19 |   buildFlagsArray = [
   |   ^
```
