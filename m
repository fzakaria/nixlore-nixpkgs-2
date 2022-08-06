From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs-cluster: 1.0.1 -> 1.0.2
Date: Sat, 06 Aug 2022 11:36:01 +0000
Message-ID: <181382.c1207199207@nixpkgs.nixlore.dev>
In-Reply-To: <181382@nixpkgs.nixlore.dev>
References: <181382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181382#issuecomment-1207199207
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think those errors in the log are expected. Compare it to the project's official CI run: https://github.com/ipfs-cluster/ipfs-cluster/runs/7218915278?check_suite_focus=true.

I think the error in this PR is something different. Should I just rebase the commit so the test runs again? Maybe it's just a flaky test. If so, I can report it upstream.
