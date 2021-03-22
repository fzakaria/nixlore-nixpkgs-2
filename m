From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/testing-python: disable line length check
Date: Mon, 22 Mar 2021 12:27:26 +0000
Message-ID: <117219.r617462414@nixpkgs.nixlore.dev>
In-Reply-To: <117219@nixpkgs.nixlore.dev>
References: <117219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117219#pullrequestreview-617462414
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

:-1: having black be strict about formatting means the tests are more uniformly formatted and pleasant to work with. I don't want to see Nixpkgs have even _fewer_ consistently formatted files.

For cases of generated python scripts, consider running black as part of the generation.
