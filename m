From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.x86_64-unknown-redox: fix evaluation of stdenv
Date: Fri, 10 Dec 2021 10:14:53 +0000
Message-ID: <149927.c990810844@nixpkgs.nixlore.dev>
In-Reply-To: <149927@nixpkgs.nixlore.dev>
References: <149927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149927#issuecomment-990810844
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, but shouldn't it still eval? To give another example, netbsd.libc isn't supported on linux either, but I'm still able to eval+build pkgsCross.x86_64-netbsd.netbsd.libc. Shouldn't this have also been the case for relibc?

I agree, I suppose `buildPackages.relibc` is referenced somewhere where it should not be.
