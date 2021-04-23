From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.angr: don't override unicorn
Date: Fri, 23 Apr 2021 10:41:59 +0000
Message-ID: <120113.c825570401@nixpkgs.nixlore.dev>
In-Reply-To: <120113@nixpkgs.nixlore.dev>
References: <120113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120113#issuecomment-825570401
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The requirement was relaxed but it was not enough. Thus, the overriding was introduced. The overriding of `unicorn` allows `angr` to work properly ( `1.0.2-rc4` is a release that is confirmed to work at the moment).

I would argue that anyone willing to use angr should do the override themselves. It should not be part of nixpkgs.
If we allow exceptions now, the number of overrides within `pythonPackages` will just keep increasing, breaking the entire package set and making it unmaintainable.
