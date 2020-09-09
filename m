From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] castor, gitAndTools.git-interactive-rebase-tool, the-way: disable checks
Date: Wed, 09 Sep 2020 23:26:01 +0000
Message-ID: <97347.c689876016@nixpkgs.nixlore.dev>
In-Reply-To: <97347@nixpkgs.nixlore.dev>
References: <97347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97347#issuecomment-689876016
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at your fix and at the `jwt-cli` failure it's actually a little different. It seams that maybe the `jwt-cli` test is trying to parse the --test-threads argument which should be consumed by cargo. I'm not sure why exactly, but I don't think the single threaded test fix you're proposing will fix this particular issue.

I'll look into why it's happening, but if you've seen this before then I'd appreciate the help.
