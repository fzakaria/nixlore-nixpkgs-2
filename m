From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphviz: 2.50.0 -> 3.0.0
Date: Sat, 28 May 2022 07:33:15 +0000
Message-ID: <174495.c1140195348@nixpkgs.nixlore.dev>
In-Reply-To: <174495@nixpkgs.nixlore.dev>
References: <174495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174495#issuecomment-1140195348
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change won't make it into release-22.05 by release time and could potentially break lots of builds.

And, judging from the upstream refactoring scope, there is even a risk of some run-time-only breakage for things that wrap graphviz commands…
