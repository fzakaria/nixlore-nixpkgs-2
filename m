From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: added patch to support master_preferences
Date: Thu, 25 Aug 2022 18:54:45 +0000
Message-ID: <187300.r1085950802@nixpkgs.nixlore.dev>
In-Reply-To: <187300@nixpkgs.nixlore.dev>
References: <187300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187300#pullrequestreview-1085950802
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

An important question from me as the current Chromium maintainer:
Are you willing to maintain that additional patch? I.e., I'll contact you if the patch breaks and you'll rebase it. I'm asking because I don't have the time and motivation for that and ~~would~~ will remove it before it delays a stable release.

In general I'm not keen on any additional Chromium patches but I'm fine with it as long as doesn't make maintaining Chromium even more time consuming.

Also: Please write proper commit messages (https://cbea.ms/git-commit/). Thanks :) The current ones don't follow our Nixpkgs conventions and you should also add a brief description/body (the content of the PR description should be acceptable but some more details/information would make it even better). And in common.nix I'd also mention why we need this patch (for the new NixOS module functionality and I'd also add a link to the GitHub issue there or in the commit message).
