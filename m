From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 7.10.3 -> 7.10.5
Date: Tue, 19 Sep 2023 17:00:03 +0000
Message-ID: <255972.c1726092727@nixpkgs.nixlore.dev>
In-Reply-To: <255972@nixpkgs.nixlore.dev>
References: <255972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255972#issuecomment-1726092727
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My feeling is: Both: Bump to 7.10.5, then bump to 8.x.  That way, if there's any problem with the bump to 8.x, the revert goes back to a 7.x version with at least five fewer known vulnerabilities.

I'd like to keep this PR narrowly focused on the simple, low-risk 7.x bump that reduces the known-affected-CVE count, and leave the 8.x bump to a future PR.  I don't actually know that much about mattermost; I'm proposing this change mostly to make [the "Potentially vulnerable projects" line](https://repology.org/graph/repo/nix_unstable/projects_vulnerable.svg) on [this page](https://repology.org/repository/nix_unstable) go down.
