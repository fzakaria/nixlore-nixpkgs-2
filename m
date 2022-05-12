From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Thu, 12 May 2022 14:52:51 +0000
Message-ID: <172583.c1125093945@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1125093945
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the only way to properly avoid these problems is to have a custom validator - or to use wordexp itself for validation, which can only be safely done if we disallow command substitution.

Again, I am not against disabling command substitution. I want to see an actual usage of command substitution, because the only example we have right now can be rewritten to not use it anymore (`$(pwd)` -> `$PWD`). Even if we have good examples, they can always be kept in `makeShellWrapper` until we find a way to validate them.
