From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: fix load-path and native-comp-eln-load-path
Date: Thu, 15 Feb 2024 17:58:32 +0000
Message-ID: <251529.c1946782992@nixpkgs.nixlore.dev>
In-Reply-To: <251529@nixpkgs.nixlore.dev>
References: <251529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251529#issuecomment-1946782992
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericdallo

> For some reason this broke my doom-emacs

I do not think it is true given that this is a quite old PR and there is no similar report from other doom users.  Does your issue disappear if you revert some commits of this PR?

BTW, your error message reminds me of [this issue][1] and please check my [explanation][2] why you should not wrap Emacs twice.

Anyway, to improve Nixpkgs and help you, a proper issue report should be good.

[1]: https://github.com/NixOS/nixpkgs/issues/267548
[2]: https://github.com/NixOS/nixpkgs/issues/267548#issuecomment-1833505396
