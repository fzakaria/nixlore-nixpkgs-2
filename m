From: "garrison" <garrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Tue, 30 Mar 2021 02:06:25 +0000
Message-ID: <117881.c809849517@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-809849517
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LTS releases are not interchangeable, and the [release process](https://julialang.org/blog/2019/08/release-process/#long_term_support) leaves open the possibility that there might be multiple LTS versions worth using at a given time.  With regard to linux kernel packages, `lts` is not even part of the name -- instead, the current supported versions are given (e.g. `linux_4_19`).  Why do something different for julia?

I am glad to hear people are interested in maintaining julia/nix; thank you too for adding yourself to the maintainers in this PR.
