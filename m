From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyopenssl: skip test that fails on i686
Date: Tue, 15 Dec 2020 09:43:35 +0000
Message-ID: <106810.c745173396@nixpkgs.nixlore.dev>
In-Reply-To: <106810@nixpkgs.nixlore.dev>
References: <106810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106810#issuecomment-745173396
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build fails on x86-64-linux for obvious reasons: I'm not an i686 machine

I don't have an i686 machine either - I tested with `nix-build -A pkgs.pkgsi686Linux.python3.pkgs.pyopenssl`
