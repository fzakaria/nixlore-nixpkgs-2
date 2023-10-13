From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Fri, 13 Oct 2023 19:02:19 +0000
Message-ID: <257780.c1762048561@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#issuecomment-1762048561
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might need to be a separate PR, but does openpgl not build on aarch64?

Should be fixed with https://github.com/NixOS/nixpkgs/pull/260926

Though there might be additional dependencies broken with my trial cross-compilation

Update - whelp nope it's just `hdf5-threadsafe` is probably not cross-compilation compatible
