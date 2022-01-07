From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkYarnPackage: Change default arguments
Date: Fri, 07 Jan 2022 13:07:32 +0000
Message-ID: <153782.c1007392884@nixpkgs.nixlore.dev>
In-Reply-To: <153782@nixpkgs.nixlore.dev>
References: <153782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153782#issuecomment-1007392884
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, but I really don't think we should do this. It's a trade-off between allowing `mkYarn*` to work properly outside Nixpkgs and helping Nixpkgs contributors avoid IFD.
IFD is only disallowed in Nixpkgs itself, and probably not for that much longer anyway, because these functions will be able to implement RFC 92.
