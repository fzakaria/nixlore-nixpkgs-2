From: "erosennin" <erosennin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] kdeApplications: Use latest qt515 by default
Date: Sat, 24 Oct 2020 08:34:35 +0000
Message-ID: <101369.c715881511@nixpkgs.nixlore.dev>
In-Reply-To: <101369@nixpkgs.nixlore.dev>
References: <101369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101369#issuecomment-715881511
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plasma packages won't build with this patch:

```
$ nix-build --show-trace -A plasma5.plasma-desktop
error: while evaluating the attribute 'handled' at /home/erosennin/src/sbox/nixpkgs/pkgs/stdenv/generic/check-meta.nix:256:7:
while evaluating 'handleEvalIssue' at /home/erosennin/src/sbox/nixpkgs/pkgs/stdenv/generic/check-meta.nix:152:38, called from /home/erosennin/src/sbox/nixpkgs/pkgs/stdenv/generic/check-meta.nix:257:14:
Package ‘plasma-desktop-5.18.5’ in /home/erosennin/src/sbox/nixpkgs/pkgs/desktops/plasma-5/default.nix:96 is marked as broken, refusing to evaluate.
```
