From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustscan: fix build on darwin, set meta.platforms for maintainer Supersandro2000
Date: Mon, 26 Oct 2020 11:55:01 +0000
Message-ID: <101745.c716499449@nixpkgs.nixlore.dev>
In-Reply-To: <101745@nixpkgs.nixlore.dev>
References: <101745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101745#issuecomment-716499449
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So you only need the explicit platforms.all when it's a toplevel package?

Depends, some other package sets or builders will cover things like `meta.platforms` but others don't.

> I want a linter for such stuff

A couple of people have written linters for checking various things but I don't think they would cover these packages. I might come up with something just to cover go and rust.
