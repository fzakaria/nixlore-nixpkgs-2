From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove wrapper scripts from musl causing a glibc dependency
Date: Tue, 15 Dec 2020 10:13:36 +0000
Message-ID: <106940.c745189892@nixpkgs.nixlore.dev>
In-Reply-To: <106940@nixpkgs.nixlore.dev>
References: <106940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106940#issuecomment-745189892
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think musl-gcc and the like are spurious junk we can just get rid of.
If you want pure musl packages, use pkgsMusl instead.
