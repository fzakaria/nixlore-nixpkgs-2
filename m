From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils-unwrapped: expose if built with ld.gold
Date: Tue, 17 Aug 2021 22:02:13 +0000
Message-ID: <132538.c900660667@nixpkgs.nixlore.dev>
In-Reply-To: <132538@nixpkgs.nixlore.dev>
References: <132538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132538#issuecomment-900660667
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense yeah, but I wouldn't remove the `hasGold` thing. Although it is unlikely to ever change that `hasGold` -> `execFormatIsELF`, it makes code easier to understand and requires less special knowledge. Not sure if you were requesting this change even though?!
