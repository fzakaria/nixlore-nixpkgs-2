From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atlauncher: 3.4.30.0 -> 3.4.34.0
Date: Thu, 28 Sep 2023 14:29:05 +0000
Message-ID: <257299.c1739364919@nixpkgs.nixlore.dev>
In-Reply-To: <257299@nixpkgs.nixlore.dev>
References: <257299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257299#issuecomment-1739364919
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One more thing, this PR adds a breaking change (moving the working directory from `~/.atlauncher` to `~/.local/share/ATLauncher`).

If this change is done upstream and not by you then it's on them. Consider submitting an issue. You could be nice and add a wrapper script which checks if `~/.atlauncher` exists, and then symlink it. This change however i would say means you cannot backport it to 23.05.

> ... how can I make the initial window that shows up to float? ...

Also a upstream problem. Perhaps you can tag the process using xprop or whatever is the equivalent in wayland.
