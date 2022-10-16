From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewall: move rpfilter to mangle.PREROUTING to fix conntrack
Date: Sun, 16 Oct 2022 16:43:12 +0000
Message-ID: <110197.c1280006060@nixpkgs.nixlore.dev>
In-Reply-To: <110197@nixpkgs.nixlore.dev>
References: <110197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110197#issuecomment-1280006060
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a bot that runs https://github.com/nix-community/label-approved regularly and it removes approval labels [in some cases](https://github.com/nix-community/label-approved/blob/5842492714f254bd18101eabf6540918773cd4c7/src/label_approved/cli.py#L131), maybe we disable that behavior? /cc @Artturin

No, it was requested by @zowoq

> @Artturin I'm assuming the labels are from a bot? Having it label PRs as approved when the approval is outdated (the PR has new commits or force-pushed) is misleading.

https://github.com/NixOS/nixpkgs/pull/172542#issuecomment-1123697188
