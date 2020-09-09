From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All faust software fails to build: impure path in link
Date: Wed, 09 Sep 2020 16:11:24 +0000
Message-ID: <97531.c689664752@nixpkgs.nixlore.dev>
In-Reply-To: <97531@nixpkgs.nixlore.dev>
References: <97531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97531#issuecomment-689664752
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect that script we have in wrapper gets confused by (re-)definition of `$TMP`.
