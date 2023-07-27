From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: makeWrapper doesn't cross compile to windows
Date: Thu, 27 Jul 2023 17:53:11 +0000
Message-ID: <245615.c1654120625@nixpkgs.nixlore.dev>
In-Reply-To: <245615@nixpkgs.nixlore.dev>
References: <245615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245615#issuecomment-1654120625
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay interesting. If I try to build for pkgs.pkgsCross.mingw32. It builds. If I try to build for pkgs.pkgsCross.mingwW64 it does not build and I get the error above.
