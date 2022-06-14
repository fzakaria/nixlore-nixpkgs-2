From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Tue, 14 Jun 2022 12:26:12 +0000
Message-ID: <174634.c1155115645@nixpkgs.nixlore.dev>
In-Reply-To: <174634@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#issuecomment-1155115645
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GTK2 reached it's end of life roughly 4 years after QT4: https://blog.gtk.org/2020/12/16/gtk-4-0/
> 
> "applications are still working" is always debatable. python2 "stilI works", as well, but it's unsupported, libraries aren't remaining compatible and it's most likely a security hazard.
> 
> IMO this is mainly about maintainability and trying to have software, especially something as large and integral as a framework like QT, in our repository where there is an upstream that at least tries to support and maintain it. Nobody is stopping anyone from having a flake or maintaining these things out of tree, which is why I think something like https://github.com/fossar/nix-phps is a commendable project, but having these things in nixpkgs creates the illusion of being able to support them in an official capacity. Which we are 100% not able to.

Exactly.

Keeping unmaintained frameworks/languages/etc. around is a huge burden.
There will always be incompatible future changes breaking obsolete software and (security related) bugs in unmaintained software.

Transitions to newer versions, e.g. Python 2 to 3 or Qt 4 to 5, are a huge ordeal already as they practically always cause waves of new issues for both maintainers and users.

Beating dead horses like Python 2, Qt 4, etc. just keeps adding overhead.
