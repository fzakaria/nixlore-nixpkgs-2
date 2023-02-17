From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] himalaya: 0.6.0 -> 0.7.1
Date: Fri, 17 Feb 2023 01:49:17 +0000
Message-ID: <215330.r1293304082@nixpkgs.nixlore.dev>
In-Reply-To: <215330@nixpkgs.nixlore.dev>
References: <215330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215330#pullrequestreview-1293304082
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The `test_imap_backend` is moved into pimalaya(current in a different repo) not in the current himalaya repo anymore, this package runs the tests of `himalaya` not `pimalaya`.  Is this flag still required?

`cargoTestFlags = [ "--lib" ];`
