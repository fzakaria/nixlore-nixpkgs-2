From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Thu, 25 Aug 2022 12:56:59 +0000
Message-ID: <188272.c1227222577@nixpkgs.nixlore.dev>
In-Reply-To: <188272@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#issuecomment-1227222577
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The update script seems broken, doesn't seem to eval. I said previously I won't block on this so if you just want to drop it from this PR and deal with it in a follow up I'm fine with that.

I made a fix to make the updater work in the case that `pname` isn't explicitly passed.

> Can you share your plans and time frame for promoting for this?

I have patches ready for all the Go packages I maintain in nixpkgs and will announce the availability of gomod2nix in nixpkgs shortly after at least a few of those have been merged.
I will however _not_ try to go on some crusade to get everyone to adopt it immediately.

Additionally I also have patches for most of the packages that still use vgo2nix ready too, it's just blocked on this PR.
