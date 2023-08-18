From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 16.2.0 -> 16.2.1
Date: Fri, 18 Aug 2023 13:02:45 +0000
Message-ID: <249908.c1683888945@nixpkgs.nixlore.dev>
In-Reply-To: <249908@nixpkgs.nixlore.dev>
References: <249908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249908#issuecomment-1683888945
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't a cherry-pick of https://gitlab.com/gitlab-org/gitlab-runner/-/merge_requests/4249 instead also fix the issue?

Good find! Thanks. I couldn't find a patch which cleanly applied so I backported the patch. The patch is minimal and I expect it can be removed with the next release.
