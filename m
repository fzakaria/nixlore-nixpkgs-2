From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix darwin build
Date: Sat, 14 Nov 2020 09:43:18 +0000
Message-ID: <103774.r530566916@nixpkgs.nixlore.dev>
In-Reply-To: <103774@nixpkgs.nixlore.dev>
References: <103774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103774#pullrequestreview-530566916
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> This is untested. I'm opening as draft while I wait for the build.

Ok, we can merge it then once the build (hopefully) succeeded.

> I see tests fail on aarch64, can't imagine how that could be related though

Yeah, unfortunately it seems like there are still some (hopefully only one) flaky tests on AArch64. I'll look at the older PRs to see if it's always the same one. For some reasons this also doesn't seem to be a problem on Hydra (IIRC).
(**Upate:** Only found one older PR but not the failing test as I manually restarted the build.)

Reviewed-by: primeos <primeos@users.noreply.github.com>
