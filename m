From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devilutionx: 1.4.1 -> 1.5.0
Date: Mon, 11 Sep 2023 14:46:36 +0000
Message-ID: <238457.c1714039716@nixpkgs.nixlore.dev>
In-Reply-To: <238457@nixpkgs.nixlore.dev>
References: <238457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238457#issuecomment-1714039716
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So [devilutionx 1.5.1](https://github.com/diasurgical/devilutionX/releases/tag/1.5.1) was released last week, and I tried it on this branch. The progress is, now it crashes before the main menu, with an error message :tada: 

```
VERBOSE: Unhandled SDL event: SDL_AUDIODEVICEADDED 1
ERROR: Missing file: fonts\24-00.pcx
ERROR: Error loading font: fonts\24-00.clx
[1]    50663 segmentation fault (core dumped)  /nix/store/m19m8adj3sv9sm7r2ca89znjxknwhis8-devilutionx-1.5.1/bin/devilutionx
```
