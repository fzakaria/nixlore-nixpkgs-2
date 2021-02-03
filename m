From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add test references
Date: Wed, 03 Feb 2021 20:35:15 +0000
Message-ID: <111684.r582777917@nixpkgs.nixlore.dev>
In-Reply-To: <111684@nixpkgs.nixlore.dev>
References: <111684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111684#pullrequestreview-582777917
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yep, that seems to have been the case.

Diff LGTM! (However, do note that one should still manually run `@ofborg test zfs.unstable` on related PRs, since `isUnstable` is false by default -- ofborg doesn't do permutations of these flags to check evaluation / compilation / tests / etc.)

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
