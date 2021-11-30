From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: __toString attrs considered strings
Date: Tue, 30 Nov 2021 18:15:15 +0000
Message-ID: <136063.c982894317@nixpkgs.nixlore.dev>
In-Reply-To: <136063@nixpkgs.nixlore.dev>
References: <136063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136063#issuecomment-982894317
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we fix this in Nix itself, it's gonna get a bit hairy regarding `builtins.isAttrs` and `builtins.typeOf`. If `builtins.isString` returns `true`, can `builtins.isAttrs` still also return `true`? What should `builtins.typeOf` return, `"string"` or `"set"`?
