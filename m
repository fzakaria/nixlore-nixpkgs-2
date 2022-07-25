From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-branchless: add patch for test failures with latest Git
Date: Mon, 25 Jul 2022 07:29:55 +0000
Message-ID: <182370.r1048982793@nixpkgs.nixlore.dev>
In-Reply-To: <182370@nixpkgs.nixlore.dev>
References: <182370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182370#pullrequestreview-1048982793
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

According to upstream a new release is not possible at this point because there are some features in the backlog that have to be completed first. A new tag has been created which we could in principle use: https://github.com/arxanas/git-branchless/releases/tag/v0.3.13-pre.0
Since the next proper release will take some more time, cherry-picking the fix is a good solution for now.

Reviewed-by: hmenke <hmenke@users.noreply.github.com>
