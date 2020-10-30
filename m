From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Use asciidoctor instead of asciidoc for manpages
Date: Fri, 30 Oct 2020 09:43:27 +0000
Message-ID: <102020.r520509034@nixpkgs.nixlore.dev>
In-Reply-To: <102020@nixpkgs.nixlore.dev>
References: <102020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102020#pullrequestreview-520509034
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've tested this yesterday and everything still seemed fine. With the other PR merged this should be good to go now.

> I'm not sure why, but one of the arch tests now fail

IIRC that test can be flaky on AArch64, I'll try to restart the build.
If that's a problem on Hydra as well we also might want to disable that test on AArch64.

**Edit:**
On Hydra it seems fine: https://hydra.nixos.org/job/nixpkgs/trunk/git.aarch64-linux/all
I guess it only happens with `@GrahamcOfBorg`, became flaky in 2.29, or this PR has indeed some very strange effect on the tests that only breaks AArch64.

Reviewed-by: primeos <primeos@users.noreply.github.com>
