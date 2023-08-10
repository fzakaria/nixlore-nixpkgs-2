From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils not on scope at install-grub.pl
Date: Thu, 10 Aug 2023 05:14:00 +0000
Message-ID: <241356.c1672565551@nixpkgs.nixlore.dev>
In-Reply-To: <241356@nixpkgs.nixlore.dev>
References: <241356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241356#issuecomment-1672565551
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I can think of two possible solutions:
* hard code "${lib.getBin coreutils}/bin/rmdir"
* set PATH=${...} at the start of the commands passed to `-c`
**edit**: Both of this will not work, see below
