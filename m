From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: json-encoded variables viable in unit and manage script
Date: Wed, 12 Jul 2023 15:34:41 +0000
Message-ID: <243084.c1632765328@nixpkgs.nixlore.dev>
In-Reply-To: <243084@nixpkgs.nixlore.dev>
References: <243084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243084#issuecomment-1632765328
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe extending the tests in the other PR is a valuable addition?

`toShellVars` is already tested [here](https://github.com/NixOS/nixpkgs/blob/9a1074ae6b2e76f8c1ae69a5c467f4097de85516/lib/tests/misc.nix#L278), I don't think we should add this to the paperless test.
Feel free to reopen.
