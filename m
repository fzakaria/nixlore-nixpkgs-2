From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't detect UID/GID collisions
Date: Fri, 12 Feb 2021 07:54:41 +0000
Message-ID: <112647.c778039130@nixpkgs.nixlore.dev>
In-Reply-To: <112647@nixpkgs.nixlore.dev>
References: <112647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112647#issuecomment-778039130
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this some thought, since user / group creation for services is somewhat error prone manual work currently, maybe nixpkgs would benefit from some helper functions, to be used in nixos modules?
These would ensure that e.g. the user is marked as a system user, that if an explicit `uid` is used, a `gid` is given as well (otherwise it defaults to `nogroup` which is almost never a good idea) and potentially more..
