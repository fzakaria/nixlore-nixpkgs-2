From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rr: Build with gcc9
Date: Tue, 26 Jan 2021 15:02:14 +0000
Message-ID: <110846.c767602652@nixpkgs.nixlore.dev>
In-Reply-To: <110846@nixpkgs.nixlore.dev>
References: <110846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110846#issuecomment-767602652
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could ask upstream, I suppose.

I had looked into this shortly and couldn't see any patch or report matching this.  (I tried building their master with our expression, too)  Also, Fedora uses gcc 10 and I couldn't spot any countermeasure [there](https://src.fedoraproject.org/rpms/rr/tree/master) either.  Overall I don't understand why this happens, though my knowledge about using assembler in C like this is basically zero.
