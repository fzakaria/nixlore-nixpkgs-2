From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] vscodium: 1.59.1 -> 1.60.0
Date: Mon, 13 Sep 2021 06:09:24 +0000
Message-ID: <137439.c917871514@nixpkgs.nixlore.dev>
In-Reply-To: <137439@nixpkgs.nixlore.dev>
References: <137439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137439#issuecomment-917871514
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mweinelt !

I'm reading the [Criteria for backporting](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes) and I see the following:

> Anything that does not cause user or downstream dependency regressions can be backported. This includes:
> 
> * New Packages / Modules
> * Security / Patch updates
> * **Version updates which include new functionality (but no breaking changes)**
> * Services which require a client to be up-to-date regardless. (E.g. spotify, steam, or discord)
> * Security critical applications (E.g. firefox)

I set the relevant lines for this backport in bold (the third point).
