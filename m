From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: add darwin support
Date: Thu, 18 Nov 2021 11:31:15 +0000
Message-ID: <141413.c972781942@nixpkgs.nixlore.dev>
In-Reply-To: <141413@nixpkgs.nixlore.dev>
References: <141413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141413#issuecomment-972781942
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 @ktor any thoughts on the macos libraries requirement?

Hi @arkivm, unfortunately, I've never solved similar problem. I am curious about your solution though.

I would choose a pragmatic approach: push the change forward if bcompare works for you and fix the impurity only when bcompare stops working on another machine. There is no other darwin users apart from you so far so the change will not break any existing OS setup.
