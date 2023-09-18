From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntb: init at 1.4.6
Date: Mon, 18 Sep 2023 19:09:21 +0000
Message-ID: <255854.c1724216230@nixpkgs.nixlore.dev>
In-Reply-To: <255854@nixpkgs.nixlore.dev>
References: <255854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255854#issuecomment-1724216230
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg usually does a quick syntax check before running the code. If it founds syntax errors (e.g. mismatched parens) it emits red marks.

The grey marks occur at "runtime", in which the code truly runs: fetch source code, patch, compilation, installation...

Nix the language does not control this, it just delegates it to the inferior OS.
