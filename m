From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disallow declaring options named `config` and `options` (and others)
Date: Sat, 21 May 2022 13:54:40 +0000
Message-ID: <162398.c1133638498@nixpkgs.nixlore.dev>
In-Reply-To: <162398@nixpkgs.nixlore.dev>
References: <162398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162398#issuecomment-1133638498
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anything that makes this a bit stricter and exposes the underlying structure is a good thing. I would even be in favour of forcing the `imports`, `config`, ... prefixes by default unless a `collapse = true;` option was passed.

I agree. Having multiple ways to do the same basic thing made NixOS options quite confusing to me when I started, and still sometimes tricks me today.
