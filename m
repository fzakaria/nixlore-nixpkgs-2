From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Mon, 13 Jun 2022 16:43:05 +0000
Message-ID: <148550.c1154148452@nixpkgs.nixlore.dev>
In-Reply-To: <148550@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#issuecomment-1154148452
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @mkaito Why, what happened in 3.1?
> 
> Still no HIP support in Cycles on Linux at all (soon tm, maybe), and support for HIP on cards older than RDNA1 is "being researched, but very low priority", according to an unofficial AMD insider source about 2 days ago.
> 
> This was all supposed to land in 3.1. Now maybe HIP on Linux will land in 3.2. If you have a GCN5 or older card, maybe never.

 Blender 3.2 recently launched, which enables this Linux rendering on RDNA and RDNA 2 cards. It doesn't seem to be the case that anything older is being implemented yet.
