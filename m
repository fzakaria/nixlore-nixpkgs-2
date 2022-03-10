From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Thu, 10 Mar 2022 02:03:04 +0000
Message-ID: <148550.c1063576939@nixpkgs.nixlore.dev>
In-Reply-To: <148550@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#issuecomment-1063576939
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mkaito Why, what happened in 3.1?

Still no HIP support in Cycles on Linux at all (soon tm, maybe), and support for HIP on cards older than RDNA1 is "being researched, but very low priority", according to an unofficial AMD insider source about 2 days ago.

This was all supposed to land in 3.1. Now maybe HIP on Linux will land in 3.2. If you have a GCN5 or older card, maybe never.
