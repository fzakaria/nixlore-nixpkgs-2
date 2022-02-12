From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.vicious: Missing Dependencies
Date: Sat, 12 Feb 2022 11:44:39 +0000
Message-ID: <158245.c1037170653@nixpkgs.nixlore.dev>
In-Reply-To: <158245@nixpkgs.nixlore.dev>
References: <158245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158245#issuecomment-1037170653
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Most users don't use all of the widgets offered by vicious, so it makes sense to have all of them available by default
> 
> This reasoning isn't sound, it only makes sense if most people use most of the widgets. E.g. cmus and notmuch would be unnecessarily pulled. Since Vicious is a Lua module, build time is marginal, I strongly suggest disabling optional dependencies by default.

Totally makes sense. I also agree.
