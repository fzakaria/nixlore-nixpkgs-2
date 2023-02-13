From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.awswrangler: init at 2.19.0
Date: Mon, 13 Feb 2023 04:04:22 +0000
Message-ID: <213055.c1427306889@nixpkgs.nixlore.dev>
In-Reply-To: <213055@nixpkgs.nixlore.dev>
References: <213055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213055#issuecomment-1427306889
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks eval:
```
error: Function called without required argument "SPARQLWrapper" at pkgs/development/python-modules/awswrangler/default.nix:2
```
because `SPARQLWrapper` is an alias.
