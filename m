From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixopsUnstable` does not build on `x86_64-darwin` because of `zfs-user-2.1.5`
Date: Tue, 04 Oct 2022 16:03:44 +0000
Message-ID: <194333.c1267231905@nixpkgs.nixlore.dev>
In-Reply-To: <194333@nixpkgs.nixlore.dev>
References: <194333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194333#issuecomment-1267231905
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You were correct about `python3Packages.libvirt`, see #194439. There's a second build problem though, involving missing `setuptools` dependencies. This may be the same problem that blocked #193552; not sure how to proceed.
