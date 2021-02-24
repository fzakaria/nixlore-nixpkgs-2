From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: make sure all config options have the same value
Date: Wed, 24 Feb 2021 21:07:42 +0000
Message-ID: <90065.c785384939@nixpkgs.nixlore.dev>
In-Reply-To: <90065@nixpkgs.nixlore.dev>
References: <90065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90065#issuecomment-785384939
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer using `mkDefault` only where something like the hardened config requires a different setting: that way, setting options to non-stock-NixOS values will make it extra clear to the user (unlike for completely unrelated options like hardware support flags which NixOS is simply missing) that they're contradicting the "preferred" nixpkgs way.
