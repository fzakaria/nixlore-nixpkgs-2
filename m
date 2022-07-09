From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: irssi 1.4.1 fails to build on darwin arm64
Date: Sat, 09 Jul 2022 03:41:12 +0000
Message-ID: <180308.c1179471454@nixpkgs.nixlore.dev>
In-Reply-To: <180308@nixpkgs.nixlore.dev>
References: <180308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180308#issuecomment-1179471454
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jiegec Way better than mine! Would you like to make a pull request?

I am still investigating the strange behavior of ld on darwin with regard to COMMON symbols. I can't reproduce the same issue under linux even with -fcommon enabled.
