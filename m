From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] m4: build offline documentation
Date: Wed, 15 Jun 2022 18:07:55 +0000
Message-ID: <172225.c1156778138@nixpkgs.nixlore.dev>
In-Reply-To: <172225@nixpkgs.nixlore.dev>
References: <172225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172225#issuecomment-1156778138
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`autoreconfHook` results in infinity recursion. Actually downloading `config.guess` is not good enough?
