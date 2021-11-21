From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Sun, 21 Nov 2021 22:46:56 +0000
Message-ID: <122420.c974911667@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-974911667
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @r-burns and @alyssais --

Already updated with https://gitlab.com/wwcohen/qemu/-/commit/9c9f9df77c34aa0d88237edebfcd2b474910d3c3, putting darwin logic first and leaving the rest in the else statement. Assuming that's not problematic (unless I'm mistaken, this only matters at build time and doesn't stick the less common condition first in live code), it seems like it otherwise passes CI now (https://gitlab.com/wwcohen/qemu/-/pipelines/413462894). If they'd prefer that I structure as suggested by @alyssais I'll re-push and add your signed-off-by accordingly.

I'll resubmit as v2 and keep you all posted. It looks to be too late for 6.2 but I assume we're on track for 6.3!
