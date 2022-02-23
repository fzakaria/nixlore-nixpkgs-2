From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyrus_sasl: 2.1.27 -> 2.1.28
Date: Wed, 23 Feb 2022 03:16:28 +0000
Message-ID: <161417.c1048413813@nixpkgs.nixlore.dev>
In-Reply-To: <161417@nixpkgs.nixlore.dev>
References: <161417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161417#issuecomment-1048413813
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggest adding `nixosTests.parsedmarc` `nixosTests.postfix` to the `passthru.tests` as both these tests use sasl provided by `cyrus_sasl`.

Successfully built `memcached` `squid` `dovecot` `postfix` on nixos x86_64. `dovecot` on macos 10.15.

Cherry-picked back to `master`, successfully built `mutt` `libmemcached` `openldap` `nixosTests.parsedmarc` `nixosTests.postfix` on nixos x86_64.
