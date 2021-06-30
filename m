From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-21.05] volk: 2.4.1 -> 2.5.0
Date: Wed, 30 Jun 2021 13:50:58 +0000
Message-ID: <128616.c871422708@nixpkgs.nixlore.dev>
In-Reply-To: <128616@nixpkgs.nixlore.dev>
References: <128616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128616#issuecomment-871422708
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this a security fix? By what means does it meet the criteria for backporting?

From https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes
> Anything that does not cause user or downstream dependency regressions can be backported.

It is not a security fix but it still contains fixes and performance improvements.
