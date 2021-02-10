From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-plugins.matrix-synapse-shared-secret-auth: init at 1.0.2
Date: Wed, 10 Feb 2021 22:28:48 +0000
Message-ID: <112671.c777078417@nixpkgs.nixlore.dev>
In-Reply-To: <112671@nixpkgs.nixlore.dev>
References: <112671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112671#issuecomment-777078417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112671` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- matrix-synapse-plugins.matrix-synapse-shared-secret-auth

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

matrix-synapse-plugins.matrix-synapse-shared-secret-auth:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

An avoidable string conversion got detected: `    rev = "${version}";`
Please do not convert variables to a string without modifying them but use them directly instead.
