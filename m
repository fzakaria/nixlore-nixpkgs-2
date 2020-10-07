From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: shellinabox-2.20: 1 advisory [7.5]
Date: Wed, 07 Oct 2020 05:02:32 +0000
Message-ID: <99850.c704693301@nixpkgs.nixlore.dev>
In-Reply-To: <99850@nixpkgs.nixlore.dev>
References: <99850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99850#issuecomment-704693301
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This vulnerability was patched in https://github.com/NixOS/nixpkgs/pull/72620.

It appears that patch https://github.com/shellinabox/shellinabox/commit/4f0ecc31ac6f985e0dd3f5a52cbfc0e9251f6361 is version 2.21, however there is not yet a git tag or GitHub release for it and the `shellinaboxd --version` command still returns 2.20, which I have opened a PR for here: https://github.com/shellinabox/shellinabox/pull/489.
