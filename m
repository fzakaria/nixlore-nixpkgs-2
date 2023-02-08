From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.soundfile: Fix build on darwin
Date: Wed, 08 Feb 2023 09:46:10 +0000
Message-ID: <215240.c1422315139@nixpkgs.nixlore.dev>
In-Reply-To: <215240@nixpkgs.nixlore.dev>
References: <215240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215240#issuecomment-1422315139
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My only concern is that unmerged patches could be lost after force pushes, and I often expect other maintainers who disagree with me (like Sandro) to merge these PRs...

Understood.

> 
> Otherwise, would you mind adding the patch as a file?

I thought fetchpatch is preferred https://github.com/NixOS/nixpkgs/pull/161668#discussion_r818039606

Anyway, upstream is preparing for new v0.12 release https://github.com/bastibe/python-soundfile/pull/364, I'll make another PR for v0.12.0 branch, and wait for upstream responses.
