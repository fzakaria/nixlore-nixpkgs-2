From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bucklespring.src: fix sha256
Date: Wed, 05 Jan 2022 08:22:09 +0000
Message-ID: <153566.c1005473814@nixpkgs.nixlore.dev>
In-Reply-To: <153566@nixpkgs.nixlore.dev>
References: <153566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153566#issuecomment-1005473814
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe upstream re-tagged 1.5.0 by mistake. Seems that upstream later also tagged v1.5.1, maybe we can bump to 1.5.1:

https://github.com/zevv/bucklespring/releases/tag/v1.5.1

> This is a no-change version update to properly propagate the version number - I messed this up in 1.4.0/1.5.0, sorry about that

To compare the changes:

https://github.com/zevv/bucklespring/commits/v1.5.1
https://github.com/zevv/bucklespring/commits/1.5.0
