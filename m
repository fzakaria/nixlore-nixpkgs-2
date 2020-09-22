From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl-cross: fix . being included in INC
Date: Tue, 22 Sep 2020 14:20:56 +0000
Message-ID: <98466.c696753997@nixpkgs.nixlore.dev>
In-Reply-To: <98466@nixpkgs.nixlore.dev>
References: <98466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98466#issuecomment-696753997
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was quickly fixed upstream https://github.com/arsv/perl-cross/commit/f59d2b6a179760230d925550db78b93c410433e4 :heart: 

Will keep the current patch in place so it can be backported to `20.09` and `20.03` without bumping `perl-cross`
