From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: remove aarch64 as blocker, fixes #104550
Date: Fri, 04 Dec 2020 10:58:37 +0000
Message-ID: <104679.c738718443@nixpkgs.nixlore.dev>
In-Reply-To: <104679@nixpkgs.nixlore.dev>
References: <104679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104679#issuecomment-738718443
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are we doing a lot more staging builds these days? If memory serves well I didn't see as many during previous relases/years. Maybe just being a bit more conservative there would help? It does not solve the issue but also our capacity doesn't just continue to grow with demand.

I aim to have a weekly staging iteration. I think the average time of a cycle has dropped by several days. Even so, we have plenty of x86_64-linux building capacity, and the darwin builders also keep up, to a degree that is. The capacity of aarch64 has simply dropped spectacularly.

Also to consider is that, in the month leading to a release and after a release the staging branch of the stable branch is typically more occupied. However, it is also my impression that we have now more active people backporting mass-rebuilding changes.
