From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Wed, 18 Jan 2023 14:56:56 +0000
Message-ID: <119132.c1387206254@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#issuecomment-1387206254
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I just managed to reproduce your error reliably, by just rebasing the current branch as it is in this PR to latest `nixos-unstable`. This is great news, as I now have something to git-bisect, that must have happened in Nixpkgs in the last months (Between da141d2fef4636aca767188e7a9f6e89e65264ce and 6dccdc458512abce8d19f74195bb20fdb067df50).

Will report back as soon as I have something.
