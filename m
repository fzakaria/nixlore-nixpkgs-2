From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.03] fzf: 0.20 -> 0.22
Date: Wed, 16 Sep 2020 22:15:16 +0000
Message-ID: <98132.c693694166@nixpkgs.nixlore.dev>
In-Reply-To: <98132@nixpkgs.nixlore.dev>
References: <98132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98132#issuecomment-693694166
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This isn't an actual backport like https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#backporting-changes documents. Can you please fix this?

There are 8 commits (which I guess would be fine if they only referenced this file). However among them there is d6162dab509 which hasn't been backported and touches tons of files. I thought that squashing all those commits and scoping the changes would be acceptable.
