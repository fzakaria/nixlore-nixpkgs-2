From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: Fix 404 error by using git instead
Date: Sun, 13 Sep 2020 11:12:50 +0000
Message-ID: <97894.c691657680@nixpkgs.nixlore.dev>
In-Reply-To: <97894@nixpkgs.nixlore.dev>
References: <97894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97894#issuecomment-691657680
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbogdan If you are okay with this, I would prefer to get it merged as-is.

I am getting a bit tired of bikeshedding how to get this file, since I have already tried four different methods for based on reiews (inlining the file in the nixpkgs repo, downloading from a debian tarball, downloading using `fetchgit` and now downloading via `fetchFromGitLab`).
