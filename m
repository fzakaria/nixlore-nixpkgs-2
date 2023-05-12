From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] yubioath-flutter: 6.1.0 -> 6.2.0
Date: Fri, 12 May 2023 08:05:41 +0000
Message-ID: <230674.c1545346203@nixpkgs.nixlore.dev>
In-Reply-To: <230674@nixpkgs.nixlore.dev>
References: <230674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230674#issuecomment-1545346203
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation, @lukegb, it verifies my assumption that `pythonPackages` and `python3.pgks` can be used (more or less) interchangeably.

I did try and use only `pythonRelaxDepsHook` without the `python3.pkgs` prefix, yet that failed the tests.

Unfortunately something seems to be missing since the test run for the latest changes with `python3.pkgs. pythonRelaxDepsHook` in `nativeBuildDependencies` fails with: `No matching distribution found for yubikey-manager==5.1.0`.

Any other ideas to approach this?
