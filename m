From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] systemd-boot-builder.py: fix crash, clean up code
Date: Fri, 18 Feb 2022 08:31:19 +0000
Message-ID: <156798.c1044136480@nixpkgs.nixlore.dev>
In-Reply-To: <156798@nixpkgs.nixlore.dev>
References: <156798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156798#issuecomment-1044136480
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/commit/ce8c102a468a795fca428d2e9576652ad8d13e59 has been [backported](https://github.com/NixOS/nixpkgs/pull/156331) to 21.11, I think that should be reverted in a separate commit before this is merged, and then that commit can be backported. @m-bdf do you want to rebase prepending a revert commit since this seems ready to merge otherwise?
