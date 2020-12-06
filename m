From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Sun, 06 Dec 2020 10:49:56 +0000
Message-ID: <106036.c739485372@nixpkgs.nixlore.dev>
In-Reply-To: <106036@nixpkgs.nixlore.dev>
References: <106036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106036#issuecomment-739485372
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of course, if ofborg completed, and you do a build anyway, if there was no need to build it will simply fetch the manual from the cache.

This would mean that unrelated PRs would fail if either of the manuals are ever broken on the base branch.
