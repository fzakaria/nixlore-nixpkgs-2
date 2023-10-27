From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Fri, 27 Oct 2023 07:22:29 +0000
Message-ID: <257525.c1782425665@nixpkgs.nixlore.dev>
In-Reply-To: <257525@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#issuecomment-1782425665
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There aren't breaking changes in this PR; there is no urgency.
> 
> I'm not comfortable with adding this test code. Like I said, it may ease _clevis_ development, but it hurts _NixOS_ development. I haven't been convinced that what I said before isn't true. If someone else feels this should be merged anyway, then go ahead because my feelings aren't super strong about this. But I think this testing methodology is the wrong approach.

I'm with you on the need to factor out the test code and make it consume properly.
