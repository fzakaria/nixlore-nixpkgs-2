From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circup: 1.2.1 -> 1.2.3
Date: Sat, 15 Jul 2023 07:46:26 +0000
Message-ID: <243314.c1636701069@nixpkgs.nixlore.dev>
In-Reply-To: <243314@nixpkgs.nixlore.dev>
References: <243314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243314#issuecomment-1636701069
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, seems to work on NixOS unstable.

```bash
$ nix-env --query --available --attr-path nix-update
nixos.nix-update  nix-update-0.18.0

$ nix-update circup --build --commit
[...]
} --extra-experimental-features flakes nix-command
$ git -C /home/fab/Documents/repos/nixpkgs commit --verbose --message circup: 1.2.1 -> 1.2.3

Diff: https://github.com/adafruit/circup/compare/refs/tags/1.2.1...1.2.3

Changelog: https://github.com/adafruit/circup/releases/tag/1.2.3 /home/fab/Documents/repos/nixpkgs/pkgs/development/tools/circup/default.nix
[circup-bump 914fefa3c20] circup: 1.2.1 -> 1.2.3
 1 file changed, 2 insertions(+), 2 deletions(-)
```
