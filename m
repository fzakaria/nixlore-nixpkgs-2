From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [backport release-23.05] tor-browser-bundle-bin: 12.0.6 -> 12.0.7, update maintainers
Date: Fri, 09 Jun 2023 07:41:33 +0000
Message-ID: <236798.r1471415416@nixpkgs.nixlore.dev>
In-Reply-To: <236798@nixpkgs.nixlore.dev>
References: <236798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236798#pullrequestreview-1471415416
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The merge conflict is probably due to these missing changes:
https://github.com/NixOS/nixpkgs/pull/231747/commits/e9d18d3644097041e634fdca7e4e956e684cb5aa

Perhaps we should just cherry-pick this commit so there aren't any conflicts in the future. Otherwise we always have to resolve the conflicts manually.
