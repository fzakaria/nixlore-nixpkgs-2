From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: escape mount options
Date: Tue, 01 Nov 2022 18:29:33 +0000
Message-ID: <197254.r1163847127@nixpkgs.nixlore.dev>
In-Reply-To: <197254@nixpkgs.nixlore.dev>
References: <197254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197254#pullrequestreview-1163847127
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The tests all pass now (including the other btrfs ones that were previously still disabled for systemd-initrd for some reason) and this change looks good to me!

Since this does add a new test to the `tested` jobset (which I mostly did since the other btrfs installer tests were all in it), hopefully someone more authoritative can give it a quick look and okay it/merge it (I'm not a committer and cannot merge PRs)

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
