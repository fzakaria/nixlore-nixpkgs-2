From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix picard crash: use consistent qt5 version
Date: Wed, 07 Oct 2020 09:48:26 +0000
Message-ID: <99465.c704824026@nixpkgs.nixlore.dev>
In-Reply-To: <99465@nixpkgs.nixlore.dev>
References: <99465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99465#issuecomment-704824026
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> picard used qt-5.15 while its dependency pyqt5 uses qt-5.14

Hey and thanks for the patch! I've just encountered a similar issue with gnuradio at https://github.com/NixOS/nixpkgs/pull/99685#issuecomment-704782836 . I'm a little bit confused. How does your patch regarding the `python3Packages` thing solve the issue? See also: https://github.com/NixOS/nixpkgs/issues/99937

FYI pyqt5 needs update (done at https://github.com/NixOS/nixpkgs/pull/99933 ) but this won't solve https://github.com/NixOS/nixpkgs/issues/99937 .
