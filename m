From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ipython: disable clipboard test on darwin
Date: Sat, 12 Feb 2022 14:14:29 +0000
Message-ID: <159516.c1037237188@nixpkgs.nixlore.dev>
In-Reply-To: <159516@nixpkgs.nixlore.dev>
References: <159516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159516#issuecomment-1037237188
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution has to be in evaluation time, i.e. shell can't do it.  On a quick glance, replacing empty lists by `null` values might even be a reasonable default for `mkDerivation` and similar functions.
