From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build with alternate compilers (Clang) on Ubuntu 18.04
Date: Mon, 07 Dec 2026 15:07:07 +0000
Message-ID: <91561.c7486272848@nixpkgs.nixlore.dev>
In-Reply-To: <91561@nixpkgs.nixlore.dev>
References: <91561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91561#issuecomment-7486272848
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As found in the thread, the failure comes from `-I/usr/include/x86_64-linux-gnu` being added to the include path by the host ROS environment; mixing host system headers into a Nix compiler environment is not supported.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
