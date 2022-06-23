From: "pwetzel" <pwetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mwprocapture: fix compile on new GCC and new linux kernel
Date: Thu, 23 Jun 2022 00:40:24 +0000
Message-ID: <176013.r1016203931@nixpkgs.nixlore.dev>
In-Reply-To: <176013@nixpkgs.nixlore.dev>
References: <176013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176013#pullrequestreview-1016203931
X-GitHub-Login: pwetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm sorry you haven't gotten any attention on this @djahandarie. I had checked for a new driver version from the vendor when 22.05 was getting close and assumed that since there wasn't one we were good to go. Bad assumption.

I was able to build a machine against your branch and my Pro Capture HDMI card worked. This package had a patch attached to it a long time ago for similar reasons when the vendor lagged, approach here makes sense to me. Backporting to 22.05 would be good.

Reviewed-by: pwetzel <pwetzel@users.noreply.github.com>
