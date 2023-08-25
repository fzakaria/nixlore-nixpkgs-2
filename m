From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Fix some more issues on staging-next related to Python bootstrap changes
Date: Fri, 25 Aug 2023 00:52:42 +0000
Message-ID: <251240.c1692601732@nixpkgs.nixlore.dev>
In-Reply-To: <251240@nixpkgs.nixlore.dev>
References: <251240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251240#issuecomment-1692601732
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, I didn't get time to run nixpkgs-review fully, but it seems like there are some failures in `fe25519`. Are they new?

It is new and hidden behind the `fountains` failure. Great catch. I found a few more packages that need similar changes and updated the PR.
