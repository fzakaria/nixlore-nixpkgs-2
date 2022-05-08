From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.mkDerivation Support creating overlay style overridable recursive attribute sets
Date: Sun, 08 May 2022 17:39:41 +0000
Message-ID: <171535.c1120458868@nixpkgs.nixlore.dev>
In-Reply-To: <171535@nixpkgs.nixlore.dev>
References: <171535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171535#issuecomment-1120458868
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> deprecate it first somehow

Should be a matter of adding a `lib.warn` call that explains briefly what to do instead.
The new way can already be used in the 21.11 release (or possibly earlier), so it won't be a problem for community expressions to switch over to it when the warning hits the channel.

Please only add the warning after the internal usages have been taken care of.
