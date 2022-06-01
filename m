From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Wed, 01 Jun 2022 08:04:33 +0000
Message-ID: <168413.c1143254685@nixpkgs.nixlore.dev>
In-Reply-To: <168413@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#issuecomment-1143254685
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> If it is let me know so I can patch.

AIUI it is [already patched](https://git.savannah.gnu.org/cgit/libtool.git/commit/m4/libtool.m4?id=da2e352735722917bf0786284411262195a6a3f6), but we need a workaround for tarballs generated with older libtool versions.
