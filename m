From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: call toString within hasInfix
Date: Sun, 24 Apr 2022 15:24:37 +0000
Message-ID: <170090.c1107863000@nixpkgs.nixlore.dev>
In-Reply-To: <170090@nixpkgs.nixlore.dev>
References: <170090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170090#issuecomment-1107863000
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that would admit way too much, eg `hasInfix "1" 2010`. apart from plugin-provided value types this new definition covers all the bases, though we could use `substring 0 9223372036854775808 content` instead of `toString` to get perfectly equivalent coercion behaviour (at the cost of an extra string copy)?
