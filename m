From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.gsasl: fix build
Date: Fri, 06 Jan 2023 06:43:17 +0000
Message-ID: <209256.c1373205574@nixpkgs.nixlore.dev>
In-Reply-To: <209256@nixpkgs.nixlore.dev>
References: <209256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209256#issuecomment-1373205574
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd leave a comment that the patch can be removed after musl is updated to the version after v1.2.3 (i.e. the next release containing https://git.musl-libc.org/cgit/musl/commit/?id=b50eb8c36c20f967bd0ed70c0b0db38a450886ba). We could also apply that patch to musl here, if you think it might cause issues in other packages.
