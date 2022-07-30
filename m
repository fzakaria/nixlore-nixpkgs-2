From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix broken seafile
Date: Sat, 30 Jul 2022 16:37:21 +0000
Message-ID: <178873.c1200248754@nixpkgs.nixlore.dev>
In-Reply-To: <178873@nixpkgs.nixlore.dev>
References: <178873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178873#issuecomment-1200248754
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is the log

Thanks for taking the time to share, unfortunately there is nothing obvious here. I noticed that your timing for starting seahub is way longer than mine: `(finished: subtest: start seahub, in 73.55 seconds)` vs `(finished: subtest: start seahub, in 19.84 seconds)`, there is maybe resource contention on your machine?

Anyway, I just rebased but cannot reproduce.
