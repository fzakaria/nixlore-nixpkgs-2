From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: remove dependence on git
Date: Tue, 14 Jun 2022 04:17:00 +0000
Message-ID: <174070.c1154690462@nixpkgs.nixlore.dev>
In-Reply-To: <174070@nixpkgs.nixlore.dev>
References: <174070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174070#issuecomment-1154690462
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SaltyKitkat Does logseq pick up git for you? There were reports of it not being available: #167967 (and my testing showed it not being picked up).

I've never met this problem. It seems to be a linking problem caused by a wrong `libz.so` version when calling the `git` from `logseq`(maybe dugite, exactly) in the report. I have no idea why it can be solved by adding `git` to `$PATH`.
