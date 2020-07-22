From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell-dicts: add support for Danish dictionary
Date: Wed, 22 Jul 2020 23:38:38 +0000
Message-ID: <93651.c662750400@nixpkgs.nixlore.dev>
In-Reply-To: <93651@nixpkgs.nixlore.dev>
References: <93651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93651#issuecomment-662750400
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LouisDK1 eval is failing because of your pname change since mkDict is still expecting a name argument.
