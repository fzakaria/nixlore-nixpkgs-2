From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Exiting tui in gdb causes a segfault
Date: Tue, 15 Dec 2020 22:22:33 +0000
Message-ID: <106868.c745605278@nixpkgs.nixlore.dev>
In-Reply-To: <106868@nixpkgs.nixlore.dev>
References: <106868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106868#issuecomment-745605278
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have opened a PR that fixes this by back-porting the fix that was already available upstream (https://sourceware.org/git/?p=binutils-gdb.git;a=commitdiff;h=a350efd4fb368a35ada608f6bc26ccd3bed0ae6b).
