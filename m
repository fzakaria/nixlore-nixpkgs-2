From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Wed, 24 Nov 2021 15:11:13 +0000
Message-ID: <122420.c977968516@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-977968516
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Review on the v2 patch has begun (https://lists.gnu.org/archive/html/qemu-devel/2021-11/msg04325.html) and it seems there'll be a reasonable bit of updating to do -- as well as further running through 9p test cases etc. I'm not going to be able to get to this until after Thanksgiving break.

The earlier v3 reviews (https://lists.gnu.org/archive/html/qemu-devel/2018-06/msg04643.html) have a healthy skepticism about how complete the proxy helper support is.

Unless there are any objections from you all about its importance for this round, in the interest of simplicity (and @AkihiroSuda's notes above about its non-production use anyway) I'm inclined to remove the proxy helper support and revert to my v2 branch before further updates.
