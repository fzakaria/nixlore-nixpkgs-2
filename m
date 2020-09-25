From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Fri, 25 Sep 2020 19:09:56 +0000
Message-ID: <89793.c699104747@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-699104747
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I don't really understand why you did that.
It would have been merged to staging, and then to master.
Could you revert that?

> Quite a lot of these seem to be due to fno-common being default now

I started taking patches, but I realized it would be a lot of work, so I added `-fcommon` to CFLAGS (can't really find it with all this mess).

Before master was merged here, all the things that I could test worked fine and I successfully build my entire system with this pr.
