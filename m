From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spidermonkey_78 fails to build on staging
Date: Mon, 23 Nov 2020 15:36:12 +0000
Message-ID: <104483.c732237578@nixpkgs.nixlore.dev>
In-Reply-To: <104483@nixpkgs.nixlore.dev>
References: <104483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104483#issuecomment-732237578
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 07:29 23.11.20, Frederik Rietdijk wrote:
> reverted the revert in 6100bc29f72b85332014bb4362721eda379e0e03
> spidermonkey_78 builds, cross-compiling numpy and cffi still works, and `python3.tests` also succeeds.

If cross-compilation still works what was the point of the actual patch?
Wasn't that also just added for cross compilation support?
