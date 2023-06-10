From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clisp: 2.49 -> 2.50pre2023-01-12; 2.50pre20171114 -> remove
Date: Sat, 10 Jun 2023 12:46:49 +0000
Message-ID: <236927.c1585651712@nixpkgs.nixlore.dev>
In-Reply-To: <236927@nixpkgs.nixlore.dev>
References: <236927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236927#issuecomment-1585651712
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like (at least) OpenGL part of CLX does not build on macOS? Although this probably means that the main console part does build.

Separately: if you consider this a replacement for the main line, maybe fix the error of my ways six years ago and use `2.49-unstable-2023-01-09` instead of a `2.50pre`-based version? (Using past versions instead of prediceted future ones for snapshots without upstream versions, as has been argued in the last couple of years)
