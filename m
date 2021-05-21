From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert nixExperimental / nixFlakes changes and deprecate nixFlakes attribute
Date: Fri, 21 May 2021 14:04:53 +0000
Message-ID: <123898.r665502805@nixpkgs.nixlore.dev>
In-Reply-To: <123898@nixpkgs.nixlore.dev>
References: <123898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123898#pullrequestreview-665502805
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

**Regarding the patches**

Even if some users may disagree about some decisions made, this PR reflects the status quo. If you want to improve Nix and speed up its development, contribute to the project.

Making Flakes appear non-experimental is not a decision for downstream to make and it will result in broken expectations.

**Removal of `nixFlakes`**

This is good because it reflects the status quo.

We can have opinions about the approach taken that lead to the status quo, which is only useful for improving the process. This PR is not about process but about the technical reality. Process can be discussed elsewhere.

Reviewed-by: roberth <roberth@users.noreply.github.com>
