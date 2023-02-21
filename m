From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] WIP: GCC with separated runtime libraries
Date: Tue, 21 Feb 2023 10:04:00 +0000
Message-ID: <132343.c1438194839@nixpkgs.nixlore.dev>
In-Reply-To: <132343@nixpkgs.nixlore.dev>
References: <132343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132343#issuecomment-1438194839
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

It is a bummer that this sort of fell by the wayside.  I just wanted to mention that enabling the goals of this PR is one of the major benefits sought by #209870.

Specifically, if that PR merges, my next project will be to start moving the libraries that are bundled with gcc into separate packages -- like this PR, but one at a time, and incrementally rather than in a big rewrite.  I would like to reuse as much of the work here as possible.
