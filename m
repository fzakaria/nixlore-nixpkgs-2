From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Mon, 22 Nov 2021 16:16:47 +0000
Message-ID: <122420.c975687936@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-975687936
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we wait on review of v2 -- I'm noticing that the original [Julia patch](https://lists.gnu.org/archive/html/qemu-devel/2018-06/msg04643.html) did do a [modification](https://lists.gnu.org/archive/html/qemu-devel/2018-06/msg04656.html) of `virtfs-proxy-helper`, which was removed when @mroi rebased to current. How important is that work from a performance perspective? Should that -- or some revision of the proof-of-concept above -- be considered for v3, assuming it'll need to be resubmitted again anyway?
