From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: cherry-pick suspected upstream fix for CVE-2023-4863
Date: Tue, 12 Sep 2023 15:56:18 +0000
Message-ID: <254775.c1715998960@nixpkgs.nixlore.dev>
In-Reply-To: <254775@nixpkgs.nixlore.dev>
References: <254775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254775#issuecomment-1715998960
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My backport of the patch seems to match Mozilla's, FWIW: https://hg.mozilla.org/releases/mozilla-release/rev/e245ca2125a6eb1e2d08cc9e5824f15e1e67a566

I've diffed the result of applying my patch and Mozilla patch, they're identical.
