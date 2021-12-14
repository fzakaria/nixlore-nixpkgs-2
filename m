From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Tue, 14 Dec 2021 21:51:36 +0000
Message-ID: <150595.c994069426@nixpkgs.nixlore.dev>
In-Reply-To: <150595@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#issuecomment-994069426
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 4362b38 this now builds, installs, and links successfully on darwin. Because `qscintilla` now specifies qt5 as a minimum (I figure this makes sense since qt6 is already being worked on as an additional package for nix), I tried to find all uses of `qscintilla` that still are on qt4, which turned up `miniaudicle` and `sqliteman`.
