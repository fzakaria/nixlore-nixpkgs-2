From: "grindhold" <grindhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_elmerfem:_9.0_=E2=86=92_unstable-2022-08-30?=
Date: Thu, 01 Sep 2022 07:09:57 +0000
Message-ID: <189014.c1233842372@nixpkgs.nixlore.dev>
In-Reply-To: <189014@nixpkgs.nixlore.dev>
References: <189014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189014#issuecomment-1233842372
X-GitHub-Login: grindhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix run .#elmerfem
```
leads to 
`error: experimental Nix feature 'nix-command' is disabled; use '--extra-experimental-features nix-command' to override`

```
nix --extra-experimental-features nix-command run .#elmerfem
```
leads to
`error: experimental Nix feature 'flakes' is disabled; use '--extra-experimental-features flakes' to override`

how am i supposed to do this? and why does it complain about flakes? i'm not using flakes here
