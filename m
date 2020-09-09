From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All faust software fails to build: impure path in link
Date: Wed, 09 Sep 2020 16:10:15 +0000
Message-ID: <97531.c689664087@nixpkgs.nixlore.dev>
In-Reply-To: <97531@nixpkgs.nixlore.dev>
References: <97531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97531#issuecomment-689664087
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At a glance I'd think that this `mktemp` usage should be fine: https://github.com/NixOS/nixpkgs/pull/93560#issuecomment-688476300
