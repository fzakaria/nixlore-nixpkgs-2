From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup, lvm2, systemd: Break cyclic dependency at a different point
Date: Thu, 03 Sep 2020 16:19:04 +0000
Message-ID: <97008.c686603173@nixpkgs.nixlore.dev>
In-Reply-To: <97008@nixpkgs.nixlore.dev>
References: <97008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97008#issuecomment-686603173
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR's approach seems to put two different instances of `systemd.out` into closures, each around 28 MiB.  I can't say I like that, at least as a long-term solution.
