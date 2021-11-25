From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use unmodified (blob-free) U-Boot for the Rock64 board
Date: Thu, 25 Nov 2021 00:51:10 +0000
Message-ID: <145506.c978642206@nixpkgs.nixlore.dev>
In-Reply-To: <145506@nixpkgs.nixlore.dev>
References: <145506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145506#issuecomment-978642206
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My Rock64 used to have a ZFS pool connected, which likely helped trigger the issues. Unfortunately, I moved that pool to my RockPro64 since I started experiencing issues with the Rock64, so it isn't easy to test anymore. I've been trying to reproduce the problem using stress-ng alongside memtester, but it has almost finished two successful memtester loops now.
