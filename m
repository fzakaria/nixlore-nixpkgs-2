From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: introduce option to control hibernation
Date: Mon, 24 Oct 2022 00:18:19 +0000
Message-ID: <171680.c1288243501@nixpkgs.nixlore.dev>
In-Reply-To: <171680@nixpkgs.nixlore.dev>
References: <171680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171680#issuecomment-1288243501
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we please get this merged? Every time I used - intentionally or unintentionally - the hibernate functionality I got ZFS pool corruption and could not mount the pool at boot. Running `zpool import -f -FX rpool` from a livecd does fix it, but it's not safe.

Hey there!

This is mostly stale because I did not have enough time to research more, so because of that is draft :|

Furthermore the cause seems to be more in case of hibernating with Swap on ZFS, see https://github.com/openzfs/zfs/issues/12842.

I will check if I can update this soon (maybe this week)? And we should decide if we make this safe step for the user or just put a bigger note of this possibly problem.
