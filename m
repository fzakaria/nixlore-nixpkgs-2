From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey: 78.1.0 -> 78.4.0
Date: Tue, 03 Nov 2020 07:53:12 +0000
Message-ID: <102543.c720959688@nixpkgs.nixlore.dev>
In-Reply-To: <102543@nixpkgs.nixlore.dev>
References: <102543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102543#issuecomment-720959688
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside from the direct update, I made the following changes:
1. The previous patches were promised to be integrated in 78.2 and seem to be (I verifiied that they all get rejected when applied to 78.4). So I removed them.

2. Spidermonkey commands have a version specific name that was copied without change since _60, I fixed that and verified it doesn't break dependent builds.
