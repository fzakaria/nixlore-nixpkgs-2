From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Tue, 22 Feb 2022 06:29:04 +0000
Message-ID: <161003.c1047467775@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1047467775
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, are the options other than `libicns`? The version in nixpkgs is actually upstream (not the fork), so it is very old and doesn’t support Retina icons. [`icnsutil`][1] does. Are there any others that are still maintain or at least updated in this decade?

[1]: https://github.com/relikd/icnsutil
