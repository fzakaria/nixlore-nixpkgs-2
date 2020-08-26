From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomad: 0.12.2 -> 0.12.3
Date: Wed, 26 Aug 2020 23:02:38 +0000
Message-ID: <96414.c681167252@nixpkgs.nixlore.dev>
In-Reply-To: <96414@nixpkgs.nixlore.dev>
References: <96414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96414#issuecomment-681167252
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, pinning packages to a specific version for like a compiler is something that is done soo very commonly in nixpkgs that I don't ever think about it. Plus, there is no downside to this for a leaf package that I can think of. As long as it's documented why in the expression so people know *why* in the future go crazy. 

> I understand that usually I'd be able to just specify buildGoPackage = buildGo114Package, but because it was requested the individual versions are implemented as files, I'm not entirely sure how to achieve that - any help would be appreciated.

I'm not sure I understand this. do u mean u want 0.12 and 0.11 to both do that but in one place? Because that would be to just change `buildGoPackage` to `buildGo114Package` in the generic expression.
