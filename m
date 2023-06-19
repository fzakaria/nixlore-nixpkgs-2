From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 6.4.3 -> 6.4.4
Date: Mon, 19 Jun 2023 07:53:51 +0000
Message-ID: <238387.c1596687875@nixpkgs.nixlore.dev>
In-Reply-To: <238387@nixpkgs.nixlore.dev>
References: <238387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238387#issuecomment-1596687875
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it's openldap-2.6.4 which is failing to build on staging.
It's a dependency of gnupg, itself a dependency of `passthru.tests.mercurial`.

The test suite for the same version of mercurial however passed fine on master:
https://github.com/NixOS/nixpkgs/pull/236706/checks?check_run_id=14117884894
