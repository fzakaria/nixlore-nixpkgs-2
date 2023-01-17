From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextflow: 22.04.5 -> 22.10.4
Date: Tue, 17 Jan 2023 04:15:38 +0000
Message-ID: <195835.c1384811562@nixpkgs.nixlore.dev>
In-Reply-To: <195835@nixpkgs.nixlore.dev>
References: <195835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195835#issuecomment-1384811562
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still pending:

1. squash all the commits related to the version bump
2. add a separate commit for adding your id to `maintainer-list.nix`

This PR should have 2 commits in total.

If anyone else is going to be listed as a maintainer, they too need to be in `maintainer-list.nix` as part of commit 2 or they will have to be removed before this will be merged.
