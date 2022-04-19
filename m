From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] python3.pkgs.twisted: 21.7.0 -> 22.2.0
Date: Tue, 19 Apr 2022 13:25:20 +0000
Message-ID: <165706.c1102649929@nixpkgs.nixlore.dev>
In-Reply-To: <165706@nixpkgs.nixlore.dev>
References: <165706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165706#issuecomment-1102649929
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We would need to backport 8aaa0192217668bd99a1c1d490a1f20db8911e42 084f4811ec23f4b0be6a10db44f6f970ba770759 as well to fix another security issue.

https://github.com/twisted/twisted/security/advisories/GHSA-c2jg-hw38-jrqq
