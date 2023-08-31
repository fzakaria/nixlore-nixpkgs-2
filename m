From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 31 Aug 2023 21:09:45 +0000
Message-ID: <237439.c1701787272@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#issuecomment-1701787272
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the `nixpkgs-check-by-name` tool was [successfully merged](https://github.com/NixOS/nixpkgs/pull/250885) this week, including a [channel fix](https://github.com/NixOS/nixpkgs/pull/252210) and a [backport](https://github.com/NixOS/nixpkgs/pull/252154), I went on to readying up this PR:
- Introduce the GitHub Actions workflow to run the tool on every PR (see the new "Check pkgs/by-name" in the PR checks!)
- Update the documentation according to previous feedback
- Add more comments and tidy up everything in general

I can confirm that this now works very well and I consider this ready to be merged!

As with the other PR, we have a meeting scheduled for next Tuesday, 2023-09-05 15:30 CEST in https://meet.jit.si/nixpkgs-architecture to do a final review and merge (if everything looks good) with the Nixpkgs Architecture Team and anybody else that wants to join :smile:

So please review this until Tuesday and we'll have it merged for Nixcon!
