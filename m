From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: add 'backups.package' option to override the restic package
Date: Wed, 27 Jul 2022 17:18:14 +0000
Message-ID: <183028.c1197067805@nixpkgs.nixlore.dev>
In-Reply-To: <183028@nixpkgs.nixlore.dev>
References: <183028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183028#issuecomment-1197067805
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This implementation looks good.

However, I'm curious: what would this allow (other than privilege dropping, which we may be able to come up with a better solution for) that the pre-backup and post-backup hooks don't? I've also asked this in the issue, but posting here for posterity.
