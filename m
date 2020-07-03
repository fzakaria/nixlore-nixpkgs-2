From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages: don't recurseIntoAttrs
Date: Fri, 03 Jul 2020 20:11:37 +0000
Message-ID: <92099.c653666873@nixpkgs.nixlore.dev>
In-Reply-To: <92099@nixpkgs.nixlore.dev>
References: <92099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92099#issuecomment-653666873
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as there are users that are willing to put in the effort to keep these packages working, I think we should keep building them. The set is already smaller than it was and will only get smaller over time as well. Security issues are something people can choose for themselves whether they consider it an issue or not. We should just avoid having any thing else depend on these packages.

Two years ago i ran a poll to ask what package sets people were interested in https://discourse.nixos.org/t/python-packages-what-versions-to-build-on-hydra/1243. Note multiple options were possible. Run it again and see what people answer. Hopefully there would be actual replies to it as well.

I spoke earlier with @adisbladis and @grahamc and we think we can have a Python 2 "overlay", so people don't need to bother with `isPy3k` in their expressions any more.
