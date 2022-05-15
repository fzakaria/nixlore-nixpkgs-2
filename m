From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Sun, 15 May 2022 17:41:46 +0000
Message-ID: <168413.c1126985024@nixpkgs.nixlore.dev>
In-Reply-To: <168413@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#issuecomment-1126985024
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, now that staging is open again for post-22.05 merges I have undrafted this PR.

Committers, please consider merging this soon.  It is on the critical path blocking Hydra from being able to produce a mips64el `bootstrap-files` tarball whose hash we can reference.

I have been using this commit on all of my machines (x86_64, aarch64, mips64el, powerpc64le) for the past month on top of `nixos-unstable` without any problems.
