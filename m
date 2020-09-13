From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rpi: 4.19.118 -> 5.4.61
Date: Sun, 13 Sep 2020 19:38:59 +0000
Message-ID: <97732.c691715328@nixpkgs.nixlore.dev>
In-Reply-To: <97732@nixpkgs.nixlore.dev>
References: <97732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97732#issuecomment-691715328
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the following changes, on top of the *upcoming u-boot-using changes*,

 * https://github.com/samueldr/nixpkgs/commit/e64ac778e6273905b6dea55bf5bec35926df2840

The kernel boots, but compared to using the foundation's 4.9-based branch, it fails to boot past stage-1. I'll be investigating the reason. The `/dev/disk/by-label` paths are not showing up.
