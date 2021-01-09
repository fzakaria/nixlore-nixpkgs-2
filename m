From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Telescope fzy native
Date: Sat, 09 Jan 2021 08:34:05 +0000
Message-ID: <106592.c757116670@nixpkgs.nixlore.dev>
In-Reply-To: <106592@nixpkgs.nixlore.dev>
References: <106592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106592#issuecomment-757116670
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't see your PR and created a similar one:
https://github.com/NixOS/nixpkgs/pull/108264

Some remarks:
- Usually is better to squash your commits when you do an update
- In the vim-plugins/generated.nix file, if you want to add only one package, is better to add to commit only that package. That reduce the possibility of a merge conflict
