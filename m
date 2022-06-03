From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: Pull tools into PATH
Date: Fri, 03 Jun 2022 22:55:03 +0000
Message-ID: <176158.r995611300@nixpkgs.nixlore.dev>
In-Reply-To: <176158@nixpkgs.nixlore.dev>
References: <176158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176158#pullrequestreview-995611300
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

debian already installs tools in /usr/sbin so I think it's a good move (ironically now I'm looking they were doing the same rename of man pages to `x.bt.8`...)

btw I also had opened https://github.com/NixOS/nixpkgs/pull/175467 for 0.15.0 update; the commits conflict a bit as I had removed the dump-new patch but new patches should apply fine... Please rebase if mine gets merged first.

I'm also annoyed I didn't noticed ofborg failure in your first PR but now I'm checking it did fail alright :/ this neutral box is misleading...

Reviewed-by: martinetd <martinetd@users.noreply.github.com>
