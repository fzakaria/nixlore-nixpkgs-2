From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: make stage3.{gmp,mpfr,mpc,isl} do what the comment says
Date: Thu, 02 Jun 2022 18:47:21 +0000
Message-ID: <169378.r994007847@nixpkgs.nixlore.dev>
In-Reply-To: <169378@nixpkgs.nixlore.dev>
References: <169378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169378#pullrequestreview-994007847
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah, I think this makes sense. I personally like the -stageX indicators to easily spot any errors where these packages leak in.

Needs rebase.

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
