From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/boot: fix after aa0f27abb06ca66a1dc99493ada65e2bbd6000c9
Date: Sun, 03 Apr 2022 17:38:34 +0000
Message-ID: <167048.c1086915029@nixpkgs.nixlore.dev>
In-Reply-To: <167048@nixpkgs.nixlore.dev>
References: <167048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167048#issuecomment-1086915029
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the boot tests are still failing for me at the moment with:
```
Check whether the channel got installed correctly
machine: must succeed: nix-instantiate --dry-run '<nixpkgs>' -A hello
machine # warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
machine # warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
machine # error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)
machine: output:
Test "Check whether the channel got installed correctly" failed with error: "command `nix-instantiate --dry-run '<nixpkgs>' -A hello` failed (exit code 1)"
cleanup
```
