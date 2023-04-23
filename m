From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: change 'sha256'-style attributes 'hash'-style attributes
Date: Sun, 23 Apr 2023 21:30:11 +0000
Message-ID: <227783.c1519172670@nixpkgs.nixlore.dev>
In-Reply-To: <227783@nixpkgs.nixlore.dev>
References: <227783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227783#issuecomment-1519172670
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually we haven't decided whether SRI hash and the hash attribute is the preferred way forward ([NixOS/rfcs#131](https://github.com/NixOS/rfcs/pull/131)), but `hash` looks nicer/DRYer than `sha256` anyway. ¯_(ツ)_/¯

Okay, I was told to keep them unchanged (`hash` and `vendorHash`) in https://github.com/NixOS/nixpkgs/pull/227351#discussion_r1174387536 . So, people seem to have different opinions about what should be.
