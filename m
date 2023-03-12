From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: 1.24-unstable-2022-11-24 -> 1.24-unstable-2023-03-02
Date: Sun, 12 Mar 2023 11:32:49 +0000
Message-ID: <220741.c1465169134@nixpkgs.nixlore.dev>
In-Reply-To: <220741@nixpkgs.nixlore.dev>
References: <220741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220741#issuecomment-1465169134
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so the problem upstream is fixed by the latest commit -- https://github.com/acmel/dwarves/commit/a9498899109d3be14f17abbc322a8f55a1067bee
Which is a regression from because we picked a more recent commit for binutils 2.40

Since stable branches aren't likely to upgrade binutils, there should be no problem building a 6.3-rc1 kernel on stable, and I can just forget about this.

I'll leave a 6.3-rc1 kernel build running overnight on binutils 2.39/pahole 1.24 just to make sure but it's taking at least 3 hours so not going to wait for that...
