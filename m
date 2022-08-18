From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: introduce option to control hibernation
Date: Thu, 18 Aug 2022 07:43:43 +0000
Message-ID: <171680.c1219145093@nixpkgs.nixlore.dev>
In-Reply-To: <171680@nixpkgs.nixlore.dev>
References: <171680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171680#issuecomment-1219145093
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that I believe that by now ZFS can be hibernated, _**as long as you do not import any pools before resuming.**_ Until we can make assurances to that effect in nixos, we probably _should_ have something like this though.

Yeah, I got this impression too reading the original ZFS issue mentioned in #106093, but I did not test further as I am using ZFS both on my desktop and laptop, and I do not use suspend neither hibernation.

As soon as I have some free time, will revisit this issue and open again the PR for further review, for now I am just using the notes from https://nixos.wiki/wiki/ZFS
