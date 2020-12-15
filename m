From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove wrapper scripts from musl causing a glibc dependency
Date: Tue, 15 Dec 2020 19:34:44 +0000
Message-ID: <106940.c745518171@nixpkgs.nixlore.dev>
In-Reply-To: <106940@nixpkgs.nixlore.dev>
References: <106940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106940#issuecomment-745518171
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you insist on cross compiling and not having glibc in the build-platform compiler, then you should cross compile from a musl build platform. Untested, but pkgsMusl.pkgsCross might do that.
