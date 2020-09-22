From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: 6.1.10 -> 6.1.14
Date: Tue, 22 Sep 2020 23:53:21 +0000
Message-ID: <97411.c697041636@nixpkgs.nixlore.dev>
In-Reply-To: <97411@nixpkgs.nixlore.dev>
References: <97411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97411#issuecomment-697041636
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @evenbrenden One change of 6.1.14 is to support some new features of 5.8 kernel, as I recalled. But not sure if that was exactly what you got.

Yep, thats what currently happens when you use kernel 5.8 with Virtualbox 6.1.10, more information available at:
https://www.virtualbox.org/ticket/19644?cversion=0&cnum_hist=8
But basically, we need this version bump.

Maybe @svanderburg can help with PR review?
