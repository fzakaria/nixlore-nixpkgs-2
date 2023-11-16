From: "dansbandit" <dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beetsPackages.filetote: init at 1.0.1
Date: Thu, 16 Nov 2023 22:14:54 +0000
Message-ID: <257943.c1815399496@nixpkgs.nixlore.dev>
In-Reply-To: <257943@nixpkgs.nixlore.dev>
References: <257943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257943#issuecomment-1815399496
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like beets does not build correctly.
```
       > The manual pages are in .sphinx/man/man.
       > installSphinxPhase
       > Executing installSphinxPhase
       > pytestCheckPhase
       > Executing pytestCheckPhase
       > Disabled tests path "test/test_aura.py" does not exist. Aborting
       For full logs, run 'nix log /nix/store/j30q0k5rxfkb4c7r7v4qpgjg03xnk7ci-beets-1.6.0.drv'.
error: 1 dependencies of derivation '/nix/store/9z2j8czpdja9cb8ay3xjzip70kdqdwx2-beets-filetote-0.4.3.drv' failed to build
```
