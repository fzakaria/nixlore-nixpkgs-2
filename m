From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Maintainers: please don't push directly to master/release branches
Date: Tue, 06 Apr 2021 12:52:33 +0000
Message-ID: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the community is close to a consensus for **strongly discouraging direct pushes** to master and release branches.

Mainly because nixpkgs is a huge project and we've hit the critical mass where things break too often and changes benefit from a review. We can not rely on discipline any longer.

There are exceptions that are allowed for the time being:

- automatic updates: those should transition to https://cli.github.com/manual/gh_pr_create or plain github actions
- release managers
- time-sensitive changes (evaluation fix, security fix, etc)
- trivial changes (typos)

For trivial changes like typos, you can prepend `[skip ci]` to commit message.

Note that there was https://github.com/NixOS/rfcs/pull/79 that will get a successor to formalize this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118661
