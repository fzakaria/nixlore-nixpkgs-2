From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portableService: tooling to create portable service images
Date: Mon, 21 Feb 2022 21:11:23 +0000
Message-ID: <161278.c1047231468@nixpkgs.nixlore.dev>
In-Reply-To: <161278@nixpkgs.nixlore.dev>
References: <161278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161278#issuecomment-1047231468
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm opening this PR for discussion firstly. I'll need help in writing some documentation (please refer me where to add it), and perhaps in creating some tests (again help wanted).

Some example usage can be seen here:
https://github.com/gdamjan/wallabag-service/blob/main/default.nix
or https://github.com/gdamjan/tt-rss-service/blob/upstream-make-portable/default.nix
and is based on my previous work, where I first implemented the creation of the portable images:
https://github.com/gdamjan/nextcloud-service
https://github.com/gdamjan/tt-rss-service
