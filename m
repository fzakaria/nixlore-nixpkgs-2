From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megacmd: 1.2.0 -> 1.4.0
Date: Mon, 10 May 2021 08:33:42 +0000
Message-ID: <122405.c836366847@nixpkgs.nixlore.dev>
In-Reply-To: <122405@nixpkgs.nixlore.dev>
References: <122405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122405#issuecomment-836366847
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pining the maintainer @wedens

> I've noticed that this package is marked as Unfree, but looking at the source repository it appears to be BSD 2-clause licensed (with certain exceptions distributed under GPL). Have I missed something?

Seems correct to me. It sadly doesn't specify the GPL version, but since the link http://www.gnu.org/copyleft/gpl.txt probably pointed to GPLv3 at the point of creation, lets say
```
license = with licenses; [ bsd2 gpl3Only ];
```

@lunik1 If you use this package, consider adding yourself to its maintainers. If you can test it, please fix https://github.com/NixOS/nixpkgs/issues/120705 for this package.
