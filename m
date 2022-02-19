From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 111: libspf2-1.2.10: 2 advisories [9.8]
Date: Sat, 19 Feb 2022 17:51:03 +0000
Message-ID: <160671.c1046071457@nixpkgs.nixlore.dev>
In-Reply-To: <160671@nixpkgs.nixlore.dev>
References: <160671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160671#issuecomment-1046071457
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following issue #138683, we have switched to the more up-to-date fork
helsinki-systems/libspf2 (2.2.12) on nixpkgs/master, but we are still using
shevek/libspf2 (1.2.10) on nixpkgs/release-21.11.

I just checked: the fork seems to have the fixes for the two CVEs listed in the
current issue, plus other fixes buffers/use-after-free fixes.

Therefore, I think we should backport PR #149589 to release-21.11 as well.
