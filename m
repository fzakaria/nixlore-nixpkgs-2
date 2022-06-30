From: "mpasternacki" <mpasternacki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs 2.15 fails to build with kernel 5.18.6
Date: Thu, 30 Jun 2022 09:09:16 +0000
Message-ID: <179551.c1170965586@nixpkgs.nixlore.dev>
In-Reply-To: <179551@nixpkgs.nixlore.dev>
References: <179551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179551#issuecomment-1170965586
X-GitHub-Login: mpasternacki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commits fixing https://github.com/openzfs/zfs/pull/13575 don't apply cleanly to 2.1.5 release, but I managed to cherry-pick the ones that fix NixOS build. I'm typing this comment from NixOS ZFS root on 5.18 now. Here's the overlay: https://gist.github.com/mpasternacki/819b7ff33c0df3f37b5687cfdeabf954
