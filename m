From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] haskellPackages: update stackage and hackage
Date: Mon, 12 Jun 2023 09:35:39 +0000
Message-ID: <236431.c1586963034@nixpkgs.nixlore.dev>
In-Reply-To: <236431@nixpkgs.nixlore.dev>
References: <236431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236431#issuecomment-1586963034
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion If there is a patch available, you can apply it, similar to

- https://github.com/NixOS/nixpkgs/pull/236431/commits/2c5704bf98d997c5e56b19a9f532a879425aa4e8
- https://github.com/NixOS/nixpkgs/pull/236431/commits/4e15d40d2dbc44a9d34e63406a180c1b44f0c971

If there is no patch available, you can ignore the offending tests, similar to:

- https://github.com/NixOS/nixpkgs/pull/236431/commits/b0731bddaea0f444bccc02d5ca1051c4223681ee

If a bunch of tests are broken, or it is difficult to figure out, you might just want to disable the test suite for now with `dontCheck`.
