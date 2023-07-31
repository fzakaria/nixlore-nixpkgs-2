From: "brokenpylons" <brokenpylons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Mon, 31 Jul 2023 22:43:40 +0000
Message-ID: <243448.c1659290219@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-1659290219
X-GitHub-Login: brokenpylons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we instead join Flutter and artifacts derivations at the root level. That way the original folder structure would be preserved, so relative paths should work normally.

Something like [this](https://github.com/NixOS/nixpkgs/compare/master...brokenpylons:nixpkgs:master).

I don't have access to a MacOS machine right now, so I haven't had the chance to see if this resolves the issue.
