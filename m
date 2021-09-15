From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Wed, 15 Sep 2021 03:55:57 +0000
Message-ID: <137838.c919678315@nixpkgs.nixlore.dev>
In-Reply-To: <137838@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#issuecomment-919678315
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really care about aarch64. I think it will be easier if we fix it on another PR and focus on the new packages here to get this merged sooner.

I actually need to fix aarch64 for my use case. But I understand it is better to have x86_64 rather sooner than later. 
My problem with aarch64 has been the slow builds. CI is faster than my local aarch64 box so I'm tweaking this PR to make it work. I have blacklisted a few tests and seems to work now.
