From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sip: ./fix-manylinux-version.patch powerpc64le->ppc64le
Date: Sat, 09 Apr 2022 21:39:11 +0000
Message-ID: <168053.c1094128312@nixpkgs.nixlore.dev>
In-Reply-To: <168053@nixpkgs.nixlore.dev>
References: <168053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168053#issuecomment-1094128312
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, I grabbed the list of tags and supported versions from [PEP 600](https://peps.python.org/pep-0600/), which does not mention powerpc64le at all. I found [an issue](https://github.com/pypa/manylinux/issues/687) which suggests that ppc64le vs. powerpc64le depends on what the distro decides. I'm not sure if the community has come to a consensus on if powerpc64le is a valid tag or not for the Python wheel specifically. A comment there suggests that the valid wheels should in fact be called powerpc64le and ppc64le be deprecated.

In any case, does a replacement for ppc64 -> powerpc64 also need to be created?
