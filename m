From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.lapack: re-enabled
Date: Wed, 17 Nov 2021 00:13:52 +0000
Message-ID: <146231.c970903389@nixpkgs.nixlore.dev>
In-Reply-To: <146231@nixpkgs.nixlore.dev>
References: <146231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146231#issuecomment-970903389
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe a solution is to only build the tests, but not run them. Or run them, but ignore failures. How can this be achieved?

I'm not sure what would go into achieving this, but we generally just disable the tests with `dontCheck` for packages with flaky test suites.
