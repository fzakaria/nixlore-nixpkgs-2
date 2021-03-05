From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: 3.1.2 -> 3.2.0
Date: Fri, 05 Mar 2021 09:41:14 +0000
Message-ID: <113932.c791300448@nixpkgs.nixlore.dev>
In-Reply-To: <113932@nixpkgs.nixlore.dev>
References: <113932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113932#issuecomment-791300448
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to update anybody following this PR on what the status is:

It's basically "ready to merge" except for the mass rebuild. I'm planning to wait for staging-next to merge into master and then asking @veehaitch to rebase this (which should hopefully take care of the mass rebuild), but this might be a little longer than usual (https://github.com/NixOS/nixpkgs/pull/114809#issuecomment-788725059).

Once https://github.com/NixOS/nixpkgs/pull/114452 merges, this should be good to go.

(I don't want to rebase this to `staging` because that would take even longer than `staging-next`, and merging a mass rebuild to `master` is not ideal.)
