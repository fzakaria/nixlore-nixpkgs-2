From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.0.1 -> 2.0.2
Date: Tue, 02 Feb 2021 08:20:48 +0000
Message-ID: <111599.c771456517@nixpkgs.nixlore.dev>
In-Reply-To: <111599@nixpkgs.nixlore.dev>
References: <111599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111599#issuecomment-771456517
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, interesting.  I wanted to debug the build failures today but lots of stuff got substituted from the cache which means that Hydra built all of this without complaints.  The build failure of `linuxPackages-libre.zfs` is expected I think due to the license of ZFS, but the other two I don't know.
