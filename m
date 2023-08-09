From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: deprecate useHardenedMalloc
Date: Wed, 09 Aug 2023 20:18:42 +0000
Message-ID: <248040.r1570436710@nixpkgs.nixlore.dev>
In-Reply-To: <248040@nixpkgs.nixlore.dev>
References: <248040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248040#pullrequestreview-1570436710
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there some documentation about the deprecation process?

I'm not aware of a universal guideline, so here's just my personal opinion:

> Is it fine to backport this deprecation warning?

Last time I was involved in a deprecation process, it was not backported. However that was not for a fix of functionality, unlike in this case. So maybe it is allowed to backport the deprecation in this case (but not the feature removal/breaking change)?

> And maybe fully remove it before 23.11 gets released.

Last time I was involved in a deprecation process, the feature was removed only *after* the next release. I set myself a bookmark and reminder to not forget to remove the deprecated feature at that time.

I'm not sure if it is needed, but you might also add a changelog/release notes entry documenting the (breaking) change.
