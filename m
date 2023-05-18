From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: Use API to merge / override configurations
Date: Thu, 18 May 2023 19:55:28 +0000
Message-ID: <230196.c1553571454@nixpkgs.nixlore.dev>
In-Reply-To: <230196@nixpkgs.nixlore.dev>
References: <230196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230196#issuecomment-1553571454
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this PR can probably wait until 23.05 is released.

Personally I won't mind, as I always use `nixos-unstable`. But I still think this is an annoying issue that may have bothered many users without them knowing about it, and they would appreciate to notice it is fixed in 23.05. I am optimistic that after [your fixup PR](https://github.com/NixOS/nixpkgs/pull/232439) and the [release notes](https://github.com/NixOS/nixpkgs/pull/232483), few to zero users will complain about incompatibilities. Let's wait for responses on #232679 in the meantime.

In anycase, I'd be glad to reach some kind of agreement regarding the issues mentioned earlier - Bash / Nix mixing readability, and using more `jq` logic vs Bash logic.
