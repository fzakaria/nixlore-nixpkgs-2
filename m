From: "PeterZainzinger" <PeterZainzinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Sun, 24 Jan 2021 12:53:42 +0000
Message-ID: <109477.c766343271@nixpkgs.nixlore.dev>
In-Reply-To: <109477@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#issuecomment-766343271
X-GitHub-Login: PeterZainzinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok , wasnt aware of that trick. Learned something here, thx! 

In an perfect world there would be something like pub2nix :) But if flutter_tools is something that doesn't evolve with every version I think we are fine here. Maybe a possibility to override this hash from mkFlutter would be nice. 

BTW, Flutter works an my machine as well with 428a6a01cf6da5f7c3b8e999992b7226b98370d3

```
❯ flutter --version                                                                                                                    nix-shell
Flutter 1.22.5 • channel stable • https://github.com/flutter/flutter.git
Framework • revision 7891006299 (6 weeks ago) • 2020-12-10 11:54:40 -0800
Engine • revision ae90085a84
Tools • Dart 2.10.5
```
