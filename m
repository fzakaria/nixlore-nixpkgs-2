From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Sat, 12 Aug 2023 05:30:23 +0000
Message-ID: <245509.c1675713708@nixpkgs.nixlore.dev>
In-Reply-To: <245509@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#issuecomment-1675713708
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has this been reported upstream (PyPA/build)? It's inevitable that name clashes can occur, but by choosing a different name it does get less likely.

The closest issue I could find to this is https://github.com/pypa/build/issues/526, in which a contributor acknowledges that the naming is unfortunate. I think it's too late to change, and luckily (or by design) they ship a CLI named pyproject-build that we can use instead.

> Please avoid force pushing. I took your commits and pushed them to the `python-updates` branch.

Thank you for kicking off the test run, I've been using its results today. I'll make sure any changes I make are new commits. 

> It's better to install them simultaneously in a single invocation.

I didn't see a way in the documentation of [installer](https://installer.pypa.io/en/stable/cli/installer/) to do this or an issue in their repository when I did a quick search. Does installation need to happen in a particular order? I was under the impression that this step doesn't do any dependency checking.
