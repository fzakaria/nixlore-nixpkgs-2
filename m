From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] systemd-boot-builder.py: fix crash, clean up code
Date: Mon, 21 Feb 2022 11:11:56 +0000
Message-ID: <156798.c1046761806@nixpkgs.nixlore.dev>
In-Reply-To: <156798@nixpkgs.nixlore.dev>
References: <156798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156798#issuecomment-1046761806
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved the merge conflict and force-pushed. Can confirm this PR solves https://github.com/NixOS/nixpkgs/issues/15962 for me (i. e. garbled error messages).

I think we should either merge this or revert the regression quickly, as this is a pretty non-obvious pitfall and risks people inadventingly booting into old generations.
