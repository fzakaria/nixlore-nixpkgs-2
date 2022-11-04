From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vim tridactyl
Date: Fri, 04 Nov 2022 15:55:02 +0000
Message-ID: <199042.c1303798050@nixpkgs.nixlore.dev>
In-Reply-To: <199042@nixpkgs.nixlore.dev>
References: <199042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199042#issuecomment-1303798050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What could be the source of non-reproducability when using `fetchSubmodules = true`?

I saw this ``fatal: invalid refspec '+refs/tags/v0.8.3^{}'`` in the logs. Could it be that upstream pinned the submodule to a tag that no longer exists and then our fetcher is always downloading HEAD?



> On what kind of machine did you compute these hashes?

NixOS unstable x86_64-linux

---

I wouldn't have merged if I'd known that the update script is flaky. In the past it worked and you could just merge the update PRs which also usually needs to be done fast otherwise you get constant merge conflicts.
