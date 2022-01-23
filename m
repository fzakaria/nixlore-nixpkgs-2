From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] samba 4.15.1 -> 4.15.3
Date: Sun, 23 Jan 2022 15:30:30 +0000
Message-ID: <156219.c1019508301@nixpkgs.nixlore.dev>
In-Reply-To: <156219@nixpkgs.nixlore.dev>
References: <156219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156219#issuecomment-1019508301
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg reports fairly low rebuilds, so why stage this?  To change, you'd have to drop the staged ancestor commits though, then force-push and finally we could retarget the PR.
