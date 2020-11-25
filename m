From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [20.09] git: 2.28.0 -> 2.29.2
Date: Wed, 25 Nov 2020 15:19:32 +0000
Message-ID: <104896.c733770584@nixpkgs.nixlore.dev>
In-Reply-To: <104896@nixpkgs.nixlore.dev>
References: <104896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104896#issuecomment-733770584
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Gitaly service from Gitlab has been updated to a version to fix some CVEs, but requires git > 2.29

So basically GitLab is broken since #104587 (or is it less severe)?:
> Gitaly is the service that provides high-level RPC access to Git repositories. Without it, no GitLab components can read or write Git data. (https://docs.gitlab.com/ee/administration/gitaly/)

If that's the case this would seem to justify a Git backport (given Git's stability / backward compatibility it should be fine).

cc @NixOS/backports
