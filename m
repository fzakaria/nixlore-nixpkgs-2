From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libffi: disable new static trampolines feature
Date: Sat, 14 Aug 2021 07:58:59 +0000
Message-ID: <133821.r730075391@nixpkgs.nixlore.dev>
In-Reply-To: <133821@nixpkgs.nixlore.dev>
References: <133821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133821#pullrequestreview-730075391
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This sounds like the right approach.  The only complication is that fixes on libffi side cause yet another stdenv rebuild...

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
