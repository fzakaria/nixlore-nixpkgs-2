From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.x86_64-unknown-redox: fix evaluation of stdenv
Date: Fri, 10 Dec 2021 08:51:25 +0000
Message-ID: <149927.c990745524@nixpkgs.nixlore.dev>
In-Reply-To: <149927@nixpkgs.nixlore.dev>
References: <149927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149927#issuecomment-990745524
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but shouldn't it still eval? To give another example, netbsd.libc isn't supported on linux either, but I'm still able to eval+build pkgsCross.x86_64-netbsd.netbsd.libc. Shouldn't this have also been the case for relibc?
