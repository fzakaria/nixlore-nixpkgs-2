From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.mergeImages` fails during `cp -R --no-clobber inputs/*/* image/`
Date: Wed, 16 Aug 2023 13:16:30 +0000
Message-ID: <248616.c1680587692@nixpkgs.nixlore.dev>
In-Reply-To: <248616@nixpkgs.nixlore.dev>
References: <248616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248616#issuecomment-1680587692
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might happen that someone is overlaying old coreutils

True, but then apparently they have a legacy software problem, in which case they should use overrides only where it is necessary, instead of a blanket override in an overlay. It is not realistic to expect all of Nixpkgs to work with arbitrary changes.
The cost of such compat logic isn't worth it; certainly not in this case, until proven otherwise. If they contribute a full time maintainer it is worth it, and if they have a legacy software problem they probably can.
