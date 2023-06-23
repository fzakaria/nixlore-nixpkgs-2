From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Fri, 23 Jun 2023 10:22:58 +0000
Message-ID: <238331.r1494880730@nixpkgs.nixlore.dev>
In-Reply-To: <238331@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#pullrequestreview-1494880730
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The same restriction should apply to "mere" warnings as well.

We need to make the alternative - the new functions - widely available before adding any warnings.
As mentioned before, we shouldn't bother third party maintainers with this migration. Their migration should be instantaneous. That implies no warnings until it's time to perform the migration, because otherwise we'll both users, who will then bother the third party maintainers, who will implement the change, break the stable release, implement a version conditional, etc. This is just about the worst UX outcome, for an issue that's not even urgent.

Please first make a PR (this one or a new one) that does not remove the functions and does not change the functions' behavior.
