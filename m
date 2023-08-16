From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php82: 8.2.8 -> 8.2.9
Date: Wed, 16 Aug 2023 21:52:19 +0000
Message-ID: <248383.c1681317046@nixpkgs.nixlore.dev>
In-Reply-To: <248383@nixpkgs.nixlore.dev>
References: <248383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248383#issuecomment-1681317046
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like this one which also was merged without considering a backport?

Also, what's wrong with backporting bugfixes which is usually why patch-level releases are published? And finally, if we skip non-security releases, how shall we apply future security releases (i.e. after 8.2.8 was skipped, how should we apply the fixes from 8.2.9 without backporting 8.2.8 first)?
