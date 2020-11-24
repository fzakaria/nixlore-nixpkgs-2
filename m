From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09, staging] glibc: fix CVE-2020-6096
Date: Tue, 24 Nov 2020 04:09:53 +0000
Message-ID: <104685.c732640731@nixpkgs.nixlore.dev>
In-Reply-To: <104685@nixpkgs.nixlore.dev>
References: <104685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104685#issuecomment-732640731
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this already mitigated in master? If yes, how and where? Why can't we backport that solution?

Yes, it was mitigated by bumping to 2.32 which I did open as a cherry-picked PR upon which I received my first ever thumbs-down on a PR :-)

Apparently the bump to 2.32 has so many changes there's still stuff in master that is broken.
