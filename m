From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{django-redis,redis,hiredis,packaging,lz4}: update and refactor
Date: Fri, 31 Dec 2021 00:26:17 +0000
Message-ID: <152550.c1003221426@nixpkgs.nixlore.dev>
In-Reply-To: <152550@nixpkgs.nixlore.dev>
References: <152550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152550#issuecomment-1003221426
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry-picked back to master for testing..)

Built `python{38,39}Packages.django-redis` on macos 10.15 & nixos x86_64.

`nixosTests.prometheus-exporters.redis` `nixosTests.babeld` `nixosTests.redis` `nixosTests.rspamd` successful x86_64.
