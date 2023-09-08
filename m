From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils not on scope at install-grub.pl
Date: Fri, 08 Sep 2023 14:41:05 +0000
Message-ID: <241356.c1711782787@nixpkgs.nixlore.dev>
In-Reply-To: <241356@nixpkgs.nixlore.dev>
References: <241356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241356#issuecomment-1711782787
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `coreutils-full` is part of `requiredPackages` and should therefore be part of the new system. So I don't quite see why it would fail, since the path should be the same (`/run/current-system/sw/bin/rmdir`) as in the ambient system.
Can you check if the install succeeds when you replace `rmdir` by `/run/current-system/sw/bin/rmdir`?
