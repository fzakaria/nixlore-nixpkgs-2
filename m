From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghcjs: fix build
Date: Sun, 30 Apr 2023 00:33:32 +0000
Message-ID: <228749.r1407038341@nixpkgs.nixlore.dev>
In-Reply-To: <228749@nixpkgs.nixlore.dev>
References: <228749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228749#pullrequestreview-1407038341
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The changes in this PR look ok to me.

I looked at the upstream branch also and noted that a dozen or so commits were added.
The currently used fork of obsidiansystems can be updated with upstream, but that could cause things to break. And using the upstream branch directly will not be possible, as the commit 9fc935f2c3ba6 is necessary, based on my testing of ghcjs with reflex-dom project, (long time ago.)

So at the moment adding this patch looks better.

Reviewed-by: dfordivam <dfordivam@users.noreply.github.com>
