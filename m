From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] express #208478 as assertions
Date: Fri, 13 Jan 2023 20:08:40 +0000
Message-ID: <210019.c1382336638@nixpkgs.nixlore.dev>
In-Reply-To: <210019@nixpkgs.nixlore.dev>
References: <210019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210019#issuecomment-1382336638
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi, I think this conversion-to-`assert`s caught a small mistake in #208478 -- the descriptions of the stages were all correct, but were shifted forward by one `stdenv` stage.  Does this sound right?
