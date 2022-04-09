From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Fix segfault in getpwuid when stat fails
Date: Sat, 09 Apr 2022 06:32:24 +0000
Message-ID: <167932.r937082611@nixpkgs.nixlore.dev>
In-Reply-To: <167932@nixpkgs.nixlore.dev>
References: <167932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167932#pullrequestreview-937082611
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The patch is very simple, and it looks good to me in context of the changed function.  (But I lack _real_ understanding of the surrounding code.)

I'm a bit worried by lack of reaction upstream for months, as far as I can tell, but I still think we should merge (before the next staging iteration starts).

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
