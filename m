From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spidermonkey_*: updates and cleanup
Date: Wed, 03 Nov 2021 09:22:59 +0000
Message-ID: <141056.c958773682@nixpkgs.nixlore.dev>
In-Reply-To: <141056@nixpkgs.nixlore.dev>
References: <141056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141056#issuecomment-958773682
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

91.3.0 is now available ([releasenotes](https://www.mozilla.org/en-US/firefox/91.3.0/releasenotes/)) which I think is worth freshening. But this release [IMO](https://github.com/NixOS/nixpkgs/pull/143034#issuecomment-953343640) starts 78 down the path with older ESR versions drifting further into potential security issues as they are not analyzed in mozilla CVEs like current releases, but the analysis and code fixes for current releases reveal potential exploits in them.
