From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: fix backward multiple outputs conditional
Date: Wed, 24 Jun 2020 22:03:16 +0000
Message-ID: <91277.c649096995@nixpkgs.nixlore.dev>
In-Reply-To: <91277@nixpkgs.nixlore.dev>
References: <91277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91277#issuecomment-649096995
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe some of the passed flags were unrecognized and failing the build.  ~Perhaps newer cmake fixed that in the meantime.~  _At that time it was even happening in some rarer cases where configure scripts were generated upstream by too old autotools, but the question here is about cmake anyway._
