From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lark-parser: 0.11.2 -> 0.11.3, python3Packages.cassandra-driver: 3.24.0 -> 3.25.0, pythonPackages.gremlinpython: unbreak
Date: Tue, 11 May 2021 13:21:14 +0000
Message-ID: <121719.c838462532@nixpkgs.nixlore.dev>
In-Reply-To: <121719@nixpkgs.nixlore.dev>
References: <121719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121719#issuecomment-838462532
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rmcgibbo I don't know what the cassandra-driver failure on Darwin is about w/o the error log. Likely a test failure. I can selectively disable tests on Darwin to try to pass it, and let downstream people figure out if it's actually working or not.

I only unbroke gremlin & cassandra b/c they showed up in the ``nix-review``, no vested interest in these packages.
