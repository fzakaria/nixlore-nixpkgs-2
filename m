From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable TASKSTATS, TASK_XACCT, TASK_DELAY_ACCT and TASK_IO_ACCOUNTING
Date: Fri, 18 Mar 2022 01:26:35 +0000
Message-ID: <164566.r913863904@nixpkgs.nixlore.dev>
In-Reply-To: <164566@nixpkgs.nixlore.dev>
References: <164566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164566#pullrequestreview-913863904
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Untested/Not built, but approving in principle because:

 - Cateee LKDDB says 2.6.20 is when [the most recent one was added](https://cateee.net/lkddb/web-lkddb/TASK_IO_ACCOUNTING.html)
 - This reduces the differing feature set between platforms since it's already enabled by default on `x86_64`.
 - In addition, other distros do it already, so it's not an obscure untested feature.

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
