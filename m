From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgbrd-grabber: 7.5.1 -> 7.6.2
Date: Mon, 08 Nov 2021 02:03:53 +0000
Message-ID: <142372.c962747646@nixpkgs.nixlore.dev>
In-Reply-To: <142372@nixpkgs.nixlore.dev>
References: <142372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142372#issuecomment-962747646
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001 Okay, this took me _way_ longer than it should have....
```
> nix search qscintilla

* nixos.qscintilla (qscintilla-qt4)
  A Qt port of the Scintilla text editing library

* nixpkgs.libsForQt5.qscintilla (qscintilla-qt5)
  A Qt port of the Scintilla text editing library
  ```
  
It looks like `qscintilla` refers to `qscintilla-qt4`
I'm not sure mixing major Qt version is something that _ever_ works, as far as I know.
If we match Qt versions by using `libsForQt5.qscintilla`, the application seems to run fine
