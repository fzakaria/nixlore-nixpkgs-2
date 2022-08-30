From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ipydatawidgets: 4.3.1.post1 -> 4.3.2
Date: Tue, 30 Aug 2022 07:29:47 +0000
Message-ID: <188483.c1231260121@nixpkgs.nixlore.dev>
In-Reply-To: <188483@nixpkgs.nixlore.dev>
References: <188483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188483#issuecomment-1231260121
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bcdarwin We could possibly drop the `disabled` line since Python 2 support will be dropped anyway. Is it possible to patch out coverage tests and remove `pytest-cov` dependency? As far as I know there shouldn't be any coverage tests.
