From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: __toString attrs considered strings
Date: Sun, 29 Aug 2021 09:36:01 +0000
Message-ID: <136063.c907761197@nixpkgs.nixlore.dev>
In-Reply-To: <136063@nixpkgs.nixlore.dev>
References: <136063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136063#issuecomment-907761197
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't we fix `builtins.isString` instead? This would IMHO lead to a fairly inconsistent behavior if you have e.g. `with builtins;` somewhere in your code and `__toString` is also known to Nix itself.
