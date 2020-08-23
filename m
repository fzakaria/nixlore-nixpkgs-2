From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/security/rngd: Disable by default
Date: Sun, 23 Aug 2020 21:22:19 +0000
Message-ID: <96092.c678826635@nixpkgs.nixlore.dev>
In-Reply-To: <96092@nixpkgs.nixlore.dev>
References: <96092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96092#issuecomment-678826635
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbraud Perhaps we should remove rngd altogether, but this is the only hardware that rngd helps for anyway. If someone explicitly enables it presumably they want it for their devices?
