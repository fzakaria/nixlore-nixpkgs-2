From: "pwetzel" <pwetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mwprocapture: fix compile on new GCC and new linux kernel
Date: Thu, 23 Jun 2022 00:46:16 +0000
Message-ID: <176013.c1163804958@nixpkgs.nixlore.dev>
In-Reply-To: <176013@nixpkgs.nixlore.dev>
References: <176013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176013#issuecomment-1163804958
X-GitHub-Login: pwetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked as I was reviewing and it still wasn't up. Like you said, hard to decide to wait when you don't know when they're going to deliver. And I doubt that they would fix the fall through stuff so we'd still need your flags line. 

I'm not a committer but it would make sense to me to ship this solution for 22.05 and update master with the vendor solution for later versions.

Edit after yours: 
They seem to have put it in the wrong spot (firmware directory instead of drivers) so we might not want to ship that URL in the package in case they fix it.
