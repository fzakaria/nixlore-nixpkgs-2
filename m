From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spidermonkey_78 fails to build on staging
Date: Sun, 22 Nov 2020 12:18:57 +0000
Message-ID: <104483.c731739213@nixpkgs.nixlore.dev>
In-Reply-To: <104483@nixpkgs.nixlore.dev>
References: <104483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104483#issuecomment-731739213
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving `_sysconfigdata__linux_x86_64-linux-gnu` breaks installing packages in a virtualenv. Reverted in 6a23dde75bd9bb0cdcc58477439aaf1e146e3623.

We should not move `_sysconfigdata` but copy or link it instead. cc @lopsided98 Testing this now...
