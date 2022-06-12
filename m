From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: Fix 31.1.0 bump
Date: Sun, 12 Jun 2022 14:03:53 +0000
Message-ID: <177295.c1153180037@nixpkgs.nixlore.dev>
In-Reply-To: <177295@nixpkgs.nixlore.dev>
References: <177295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177295#issuecomment-1153180037
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests refuse to work but that's "just" build flakiness, possibly related to too-high parallelism. Builds on my end with 6 and 24 threads.

Result of `nixpkgs-review pr 177295` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- palemoon
