From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: temporarily disable bootstrap stdenv test
Date: Sun, 13 Jun 2021 12:25:51 +0000
Message-ID: <126734.r682404966@nixpkgs.nixlore.dev>
In-Reply-To: <126734@nixpkgs.nixlore.dev>
References: <126734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126734#pullrequestreview-682404966
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This LGTM.

I cherry-picked the commits on a branch of mine and it's throwing the same error as before, in the Apple frameworks, so after stdenv but before making the bootstrap-tools. Not conclusive evidence but at least it hasn't introduced a bug before this point : )
