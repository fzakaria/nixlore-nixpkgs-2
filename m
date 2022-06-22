From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Wed, 22 Jun 2022 19:49:59 +0000
Message-ID: <168413.c1163537010@nixpkgs.nixlore.dev>
In-Reply-To: <168413@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#issuecomment-1163537010
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This thread has grown quite a bit, and I'll admit I've fallen behind on reading it.

If there's any issues that could or should be resolved upstream in `libtool` please tag me so I will see them.

I'm sure there's a mix of "old builds broke because of issues in their usage" vs "the `libtool` maintainer used a GNU specific flag in a script and blew up <niche distro>". I did what I could in terms of testing before the release, but I'll be transparent and admit that I was only able to run NixOS, Debian, Ubuntu, OSX ( aarch64 and x86_64 ), Windows ( pretty unsuccessfully ) and RHEL. And for all of those I just ran with the default tools on a box. Other than that I relied on `shellcheck` and the GNU shell portability manual, but I would be unsurprised to hear that I used a flag/utility that isn't available for certain systems.
