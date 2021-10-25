From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2021-10-15
Date: Mon, 25 Oct 2021 18:01:14 +0000
Message-ID: <141684.c951169068@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684#issuecomment-951169068
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is the exact problem darwin is having: a lack of knowledge and people. This staging-next PR is open for 11 (!) days now and only in the last two days someone found the time to check and debug if the rust ecosystem is working at all. We don't need to pretend anything, we can't support darwin with the current man power.

This is always the case when you have multiple platforms to support. What is the likelihood that two platforms are in lockstep with each other for everything? What is the likelihood that both platforms have equal numbers of developers focusing on them? Your observation could be equally made in most multi-platform projects - one child is always seemingly lagging behind.

Building monocultures is always easier, but you end up making far more universal decisions if you choose the multi-platform route.
