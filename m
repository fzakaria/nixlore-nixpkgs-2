From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3,opencv4: disable some unnecessary vendoring on Darwin
Date: Wed, 27 Sep 2023 21:23:40 +0000
Message-ID: <256444.c1738097514@nixpkgs.nixlore.dev>
In-Reply-To: <256444@nixpkgs.nixlore.dev>
References: <256444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256444#issuecomment-1738097514
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In absence of more reviews from Darwin maintainers, merging. I'm kind of unhappy with the state of this package, the broken tests at HEAD make it really hard to figure out whether new regressions are happening. But given that the alternative is marking this as insecure, I'll take the increased risk chance here - please don't hesitate to revert (but then, fix the vendoring before EOW).
