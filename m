From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualboxGuestAdditions don't build for kernel 5.18
Date: Thu, 28 Jul 2022 15:11:38 +0000
Message-ID: <182985.c1198290544@nixpkgs.nixlore.dev>
In-Reply-To: <182985@nixpkgs.nixlore.dev>
References: <182985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182985#issuecomment-1198290544
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a pull request fixing the issue: https://github.com/NixOS/nixpkgs/pull/183280 .  Maybe you can test that pull request and add a review if you have time.  Note that the pull request fixes the issue, however, in its current version, you still need to manually override the "broken" flag of the guest additions to build them.

For the record: I don't see myself as maintainer of virtualbox.
