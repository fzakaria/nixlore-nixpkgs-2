From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: Pull tools into PATH
Date: Fri, 03 Jun 2022 23:16:19 +0000
Message-ID: <176158.c1146444224@nixpkgs.nixlore.dev>
In-Reply-To: <176158@nixpkgs.nixlore.dev>
References: <176158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176158#issuecomment-1146444224
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> debian already installs tools in /usr/sbin so I think it's a good move (ironically now I'm looking they were doing the same rename of man pages to `x.bt.8`...)

Good (I didn't look at Debian).

> btw I also had opened #175467 for 0.15.0 update; the commits conflict a bit as I had removed the dump-new patch but new patches should apply fine... Please rebase if mine gets merged first.

Sure.

> I'm also annoyed I didn't noticed ofborg failure in your first PR but now I'm checking it did fail alright :/ this neutral box is misleading...

That failure was not due to my PR, though, was it?
