From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Thu, 14 Jan 2021 08:32:36 +0000
Message-ID: <97101.c760019159@nixpkgs.nixlore.dev>
In-Reply-To: <97101@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#issuecomment-760019159
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Cleaned up the commits and messages, should be ready to merge after a final test build. `diff-pdf` and `plover.stable` seem to have failed for unrelated reasons. Maybe this is fixed by the rebase.

> There is a python package named pkgconfig and it would be great to distinguish them. Also eventually we want to remove the alias to pkgconfig. Also when things got changed recently we can't rely on how it is done everywhere else if everywhere else might not be changed yet.

I see how this on your refactoring agenda, and I agree it should be done. But this is my first PR and it already took 3 months to get ready, because building on Darwin is such a pain that I cannot even do my own `nixpkgs-review` any more. Refactoring something I don't completely understand yet will delay this PR even further. Why don't we try to merge this first, you create the refactoring PR and ping me for a review?
