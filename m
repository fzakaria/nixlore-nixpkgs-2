From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Fix _CS_PATH to include default profile
Date: Fri, 21 Jan 2022 00:10:07 +0000
Message-ID: <94937.c1018037425@nixpkgs.nixlore.dev>
In-Reply-To: <94937@nixpkgs.nixlore.dev>
References: <94937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94937#issuecomment-1018037425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Surely another distro that uses nixpkgs would use their own libc and not NixOS's version of glibc.

Nope, everything is linked against the libc in nixpkgs.

> Besides, you cannot know for sure what the correct default directories on any other OS are.

But ``/bin:/usr/bin`` is a pretty good guess which works 99% of the time and removing it from the defaults is bound to break things for people that use nixpkgs on none nixos like me.
