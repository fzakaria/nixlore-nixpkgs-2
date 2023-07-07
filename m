From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: use the short form argument to base64 for busybox compatibility.
Date: Fri, 07 Jul 2023 08:39:15 +0000
Message-ID: <241949.c1625058165@nixpkgs.nixlore.dev>
In-Reply-To: <241949@nixpkgs.nixlore.dev>
References: <241949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241949#issuecomment-1625058165
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth good point on adding the test, I will do that.

I don't get your last comment though, that this wouldn't be a busybox test, what would you call it then? I don't think it's necessarily a good idea to have a bigger test that tests multiple things and has busybox on the path, since the common case is still to use coreutils rather than busybox.
