From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Systemd stage 1 fsck
Date: Fri, 17 Feb 2023 01:12:00 +0000
Message-ID: <208269.r1302531178@nixpkgs.nixlore.dev>
In-Reply-To: <208269@nixpkgs.nixlore.dev>
References: <208269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208269#pullrequestreview-1302531178
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The diff looks reasonable to me, and the new fsck test passes on my system

I've been running this on my machine (only patching `systemdStage1` to avoid too many rebuilds) for a few days now and have not noticed issues, but I admittedly don't have any filesystems marked `neededForBoot` that need fsck

Other systemd-stage-1 tests I ran all still succeeded as well

Thank you for this work!

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
