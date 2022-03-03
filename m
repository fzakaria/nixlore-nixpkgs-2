From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disallow declaring options named `config` and `options` (and others)
Date: Thu, 03 Mar 2022 15:35:39 +0000
Message-ID: <162398.c1058164321@nixpkgs.nixlore.dev>
In-Reply-To: <162398@nixpkgs.nixlore.dev>
References: <162398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162398#issuecomment-1058164321
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good. For new nixos users, this collapsing logic is not super clear. Most examples they first encounter are config-only and they get confused about the nature of nixos modules. Anything that makes this a bit stricter and exposes the underlying structure is a good thing. I would even be in favour of forcing the `imports`, `config`, ... prefixes by default unless a `collapse = true;` option was passed.
