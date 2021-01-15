From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkhttpd service: chroot option
Date: Fri, 15 Jan 2021 22:09:15 +0000
Message-ID: <103991.c761224215@nixpkgs.nixlore.dev>
In-Reply-To: <103991@nixpkgs.nixlore.dev>
References: <103991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103991#issuecomment-761224215
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg is the module author I believe.

You need to add [`CAP_SYS_CHROOT`](https://linux.die.net/man/2/chroot) to `AmbientCapabilities`, conditional on the chroot option being set of course.
