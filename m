From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs.meta.platforms: restrict to upstream-supported $TARGET_CPUs
Date: Mon, 02 Jan 2023 02:46:36 +0000
Message-ID: <194148.c1368617568@nixpkgs.nixlore.dev>
In-Reply-To: <194148@nixpkgs.nixlore.dev>
References: <194148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194148#issuecomment-1368617568
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that we are deeply checking meta attributes (hooray!) it is necessary to rebase upon #208686 and #208687 in order to not fail the `check-meta.nix`.  This PR now includes some commits from those PRs in order to keep CI happy.
