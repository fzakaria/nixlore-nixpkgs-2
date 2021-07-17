From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xarchiver: replace unfree rar handler
Date: Sat, 17 Jul 2021 19:26:34 +0000
Message-ID: <130331.c881948391@nixpkgs.nixlore.dev>
In-Reply-To: <130331@nixpkgs.nixlore.dev>
References: <130331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130331#issuecomment-881948391
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 wrote:
> Is there any difference between the two?

unar is released under a free licence while unrar is not.
Both support unpacking RAR files up to RAR version 5.0 (the latest to date).

Note that Debian suggests unar and not unrar as an optional dependency for the
xarchiver package: https://packages.debian.org/buster/xarchiver

> Does upstream has any doc about this? I couldn't find any.

I could not find any documentation on Xarchiver's side either, but here are the
two commits adding support for unar since xarchiver version 0.5.4.11:

* https://github.com/ib/xarchiver/commit/ddb96b646e9548c8752a42d10d9b6c187418b3d6
* https://github.com/ib/xarchiver/commit/4490d82c71abb04e9f0c3ade8723a6cbb6a863f4
