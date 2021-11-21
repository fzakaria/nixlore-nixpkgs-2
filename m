From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Sun, 21 Nov 2021 18:41:58 +0000
Message-ID: <122420.c974871144@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-974871144
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick update @alyssais:

I've updated the branch to correctly reflect the Signed-off-by and current review status for upstream in preparation for a v2 submission, and have pushed it to https://gitlab.com/wwcohen/qemu/-/tree/9p-darwin.

As predicted by the qemu maintainers, this doesn't fully pass their Gitlab CI, with breakage on building for dockcross-win ~~and alpine~~:
https://gitlab.com/wwcohen/qemu/-/pipelines/413401227

I'll try to keep resolving these ~~(the alpine issue looks to be a simple header change I need to update)~~, but for dockcross, meson isn't my strongest suit -- if any of you have time in the meantime please feel free to take a look at what would need to change!

Once that branch is passing their CI in full I'll resubmit the patchset.

Update: alpine issue resolved with header changes
