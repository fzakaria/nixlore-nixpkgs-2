From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baloo: patch to support btrfs better
Date: Sun, 09 Jul 2023 08:34:40 +0000
Message-ID: <238872.c1627647789@nixpkgs.nixlore.dev>
In-Reply-To: <238872@nixpkgs.nixlore.dev>
References: <238872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238872#issuecomment-1627647789
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All indexed directories are on btrfs. I have tried disabling, purging and re-enabling, and after waiting for the indexing to happen and two reboots I am happy to report that no pointless reindexing seems to be happening any more, and on top the index is much smaller now because it does not contain the several copies of the old entries any more. Maybe recommending this in the release notes would be a good idea?
