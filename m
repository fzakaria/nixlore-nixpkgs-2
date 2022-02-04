From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obconf: Re-init at unstable-2015-02-13
Date: Fri, 04 Feb 2022 11:25:50 +0000
Message-ID: <157868.c1029900877@nixpkgs.nixlore.dev>
In-Reply-To: <157868@nixpkgs.nixlore.dev>
References: <157868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157868#issuecomment-1029900877
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I only noticed the removal of `obconf` because it was in my `systemPackages` - not because I actually use it regularly. So even though I prepared this PR I don't have too strong of an opinion on the matter. Either using `obconf-qt` or putting my resurrected package version in a private overlay works for me as well as having `obconf` in `nixpkgs`. I just thought I'd be nice to restore `obconf` because it seemed easy to do and low-maintenance, but if there are crash bugs I can't reproduce there's not too much I can do about it.
