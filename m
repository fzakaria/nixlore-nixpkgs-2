From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: allow optional module args
Date: Wed, 12 Jul 2023 21:06:07 +0000
Message-ID: <240436.c1633214399@nixpkgs.nixlore.dev>
In-Reply-To: <240436@nixpkgs.nixlore.dev>
References: <240436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240436#issuecomment-1633214399
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> an option has a single value, where _module.args is the option

I only made this because there are special args passed outside of `_module.args`. But you're right, this seems impossible to implement with the given constraints, so I'll close this.
