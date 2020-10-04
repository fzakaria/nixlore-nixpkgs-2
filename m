From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve support for the rr debugger in nixos containers
Date: Sun, 04 Oct 2020 08:20:24 +0000
Message-ID: <99535.c703220795@nixpkgs.nixlore.dev>
In-Reply-To: <99535@nixpkgs.nixlore.dev>
References: <99535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99535#issuecomment-703220795
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The apppropriate section of the systemd v243 manual states:

https://github.com/systemd/systemd/blob/efb536d0cbe2e58f80e501d19999928c75e08f6a/man/systemd-nspawn.xml#L979-L994

The functionality appears to be implemented at https://github.com/systemd/systemd/blob/efb536d0cbe2e58f80e501d19999928c75e08f6a/src/core/dbus-execute.c#L1507 .

https://github.com/systemd/systemd/blob/ae366f3acbc1a45504e9875099b17a7e1a221d03/src/core/execute.c#L1431

https://github.com/systemd/systemd/blob/v243/src/core/load-fragment.c#L2765

https://github.com/systemd/systemd/blob/v243/src/shared/seccomp-util.c#L1021

The code for v246 is somewhat different.
