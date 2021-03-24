From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: add util-linuxMinimal to nativeBuildInputs; skip flakey test
Date: Wed, 24 Mar 2021 19:03:20 +0000
Message-ID: <117295.c806080014@nixpkgs.nixlore.dev>
In-Reply-To: <117295@nixpkgs.nixlore.dev>
References: <117295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117295#issuecomment-806080014
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want to unblock channels, so I'm going to merge as soon as this is green. If this is actually blocking, then we want this in ASAP to prepare for upcoming security bumps. If it isn't, we'll need to disable the flakey test until upstream can figure out why this is happening.

EDIT: Since we want to unblock, I'm also adding a commit that will skip the flakey test until we know how to fix it (especially since ofborg has now failed with the same issue).
