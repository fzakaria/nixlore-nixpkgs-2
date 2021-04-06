From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qqc2-breeze-style: init at 5.21.3
Date: Tue, 06 Apr 2021 01:11:25 +0000
Message-ID: <118637.c813752415@nixpkgs.nixlore.dev>
In-Reply-To: <118637@nixpkgs.nixlore.dev>
References: <118637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118637#issuecomment-813752415
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118637` at d67eaf59 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libsForQt512.qqc2-breeze-style

  1 package failed to build:

- libsForQt514.qqc2-breeze-style <https://gist.github.com/eea4e478180c4e84669982880f9928d5>

  1 package built successfully:

- libsForQt5.qqc2-breeze-style (libsForQt515.qqc2-breeze-style ,plasma5Packages.qqc2-breeze-style)

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`fdl12` is a deprecated license, please check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118637` at d67eaf59 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libsForQt512.qqc2-breeze-style

  1 package failed to build:

- libsForQt514.qqc2-breeze-style <https://gist.github.com/96ba953373f5d66d6fc2e13f34efd7f6>

  1 package built successfully:

- libsForQt5.qqc2-breeze-style (libsForQt515.qqc2-breeze-style ,plasma5Packages.qqc2-breeze-style)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
