From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-media-sdk: 20.4.1 -> 20.5.1
Date: Wed, 14 Apr 2021 11:26:05 +0000
Message-ID: <116190.c819445025@nixpkgs.nixlore.dev>
In-Reply-To: <116190@nixpkgs.nixlore.dev>
References: <116190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116190#issuecomment-819445025
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `nixpkgs-review pr 116190` I see:

```
❯ nixpkgs-review pr 116190
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/116190/head:refs/nixpkgs-review/1
$ git worktree add /home/asymmetric/.cache/nixpkgs-review/pr-116190-15/nixpkgs 950e92cac195f15a5be1f83ed164325f2ef6dab3
Preparing worktree (detached HEAD 950e92cac19)
Updating files: 100% (25406/25406), done.
HEAD is now at 950e92cac19 Merge pull request #119368 from flokli/rl-systemd-mutable
$ git merge --no-commit 7bd31376dcaf76773d977422d2f0cca7bbf1e227
Automatic merge went well; stopped before committing as requested
warning: unknown setting 'experimental-features'
warning: unknown setting 'experimental-features'
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/asymmetric/.cache/nixpkgs-review/pr-116190-15/build.nix
warning: unknown setting 'experimental-features'
[0 built (1 failed)]
error: error: builder for '/nix/store/m99wh39ksjxnsg8xzp8p2zxp07g7qrsk-env.drv' failed with exit code 1;
       last 3 log lines:
       > Error: detected mismatched Qt dependencies:
       >     /nix/store/bwavnal7mgmdxm5mbjlmj0dghmdlxd0d-qtbase-5.14.2-dev
       >     /nix/store/mrfj2np813z633gbgdkc4ficw56rpl6l-qtbase-5.15.2-dev
       For full logs, run 'nix log /nix/store/m99wh39ksjxnsg8xzp8p2zxp07g7qrsk-env.drv'.
https://github.com/NixOS/nixpkgs/pull/116190
5 packages marked as broken and skipped:
libsForQt512.kdenlive libsForQt512.soundkonverter libsForQt514.kdenlive python38Packages.rl-coach python39Packages.rl-coach

26 packages built:
MIDIVisualizer ffmpeg-full handbrake intel-media-sdk libsForQt5.kdenlive soundkonverter libsForQt514.soundkonverter liquidsoap manim olive-editor printrun python38Packages.baselines python38Packages.gym python38Packages.moderngl-window python38Packages.pydub python38Packages.pyglet python38Packages.pytmx python38Packages.roboschool python39Packages.baselines python39Packages.gym python39Packages.moderngl-window python39Packages.pydub python39Packages.pyglet python39Packages.pytmx python39Packages.roboschool webcamoid
```
