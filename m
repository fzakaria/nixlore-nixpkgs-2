From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] connman: 1.41 -> 1.42
Date: Thu, 24 Aug 2023 07:56:52 +0000
Message-ID: <250222.c1691194254@nixpkgs.nixlore.dev>
In-Reply-To: <250222@nixpkgs.nixlore.dev>
References: <250222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250222#issuecomment-1691194254
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Can you write in the commit message why you're removing the existing maintainer?
To my understanding it was because the previous maintainer is not working on the package for several versions.

> Does the patch not have an upstream we can fetch from? Will it be upstreamed? These are things worth writing a comment about in the code or commit message.

Upstream hecked up their dist tarball for 1.42. The fix was committed a few days ago so it will be fixed in the next release, we can just delete it after. The file is simply taken from the repo: #250307 is another approach to the same thing, by not using a dist tarball, instead just using the git tag.
