From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: use qt-5 mkDerivation for wrapQtAppsHook
Date: Tue, 22 Sep 2020 21:17:14 +0000
Message-ID: <96985.c696987073@nixpkgs.nixlore.dev>
In-Reply-To: <96985@nixpkgs.nixlore.dev>
References: <96985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96985#issuecomment-696987073
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@graham33 please, if you'd test this on Darwin it'll be helpful. Something like this should work:

https://github.com/doronbehar/nixpkgs/commit/7c6db8863e70add4d9cb63772d2584584b5a94b8

The refactoring I'm working on are for Octave 6, and they come along other changes, so don't wait for me. I also did not find time to test the `mkDerivation` thing while testing my changes.
