From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: Optimize pipe, showWarnings and toHexString
Date: Sun, 29 Aug 2021 21:44:17 +0000
Message-ID: <135840.c907879333@nixpkgs.nixlore.dev>
In-Reply-To: <135840@nixpkgs.nixlore.dev>
References: <135840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135840#issuecomment-907879333
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As much as I appreciate your optimizations, I wonder if the process is effective. Are you aware of the evaluation flamegraph? It's far from an accurate profiling tool, but might be useful, if you didn't already know about it. Some other approaches are to optimize the interpreter itself, to improve profiling tooling (I know @Mic92 is interested in this too) and to look for functions that are suitable for turning into a builtin.
