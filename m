From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ccache:_4.4_=E2=86=92_4.4.1?=
Date: Sun, 12 Sep 2021 22:52:21 +0000
Message-ID: <137387.c917725240@nixpkgs.nixlore.dev>
In-Reply-To: <137387@nixpkgs.nixlore.dev>
References: <137387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137387#issuecomment-917725240
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the trim_dir test has failed on hydra for x86_64-linux since before this PR, seems like it's flaky. It fails consistently on my machine even with enableParallelChecking = false, maybe we should just disable it.
