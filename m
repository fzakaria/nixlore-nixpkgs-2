From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] iperf: apply patch for CVE-2023-38403
Date: Wed, 19 Jul 2023 17:09:54 +0000
Message-ID: <244368.c1642455112@nixpkgs.nixlore.dev>
In-Reply-To: <244368@nixpkgs.nixlore.dev>
References: <244368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244368#issuecomment-1642455112
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm in favor of porting the updates. The user-visible changes all look like bugfixes.


Fine by me. My only real fear is this improvement:

> fq-rate (PR #1461, Issue #1366), and bidirectional flag (Issue #1428, PR #1429) were added to the JSON output.


but I'm guessing it is reasonable enough.

https://github.com/esnet/iperf/blob/3.14/RELNOTES.md



Waiting on #244367 and I will deal with the cherry picks.
