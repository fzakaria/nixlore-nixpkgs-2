From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Backport account rate limit fixes and tmpfile removal
Date: Sun, 14 Feb 2021 13:51:03 +0000
Message-ID: <112145.c778780895@nixpkgs.nixlore.dev>
In-Reply-To: <112145@nixpkgs.nixlore.dev>
References: <112145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112145#issuecomment-778780895
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wiping `/var/lib/acme` and then rebooting fixes the problem. This suggests that the new module is correct when starting from empty state, but that the previous module could end up in situations which are incompatible with the new module.
> 
This too is odd because you deleted your `/var/lib/acme` directory before rebooting. I can't think of anything that would persist like that before and after the patch...
