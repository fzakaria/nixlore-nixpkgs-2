From: "mateon1" <mateon1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: allow for empty/unmanaged configs
Date: Sun, 30 Oct 2022 21:20:53 +0000
Message-ID: <198691.c1296353620@nixpkgs.nixlore.dev>
In-Reply-To: <198691@nixpkgs.nixlore.dev>
References: <198691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198691#issuecomment-1296353620
X-GitHub-Login: mateon1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mateon1 Does this work for you?

I can confirm that the latest commit, 1bc9f8c builds with my config. I unfortunately can't test whether it runs because of an unrelated issue, #198319 preventing me from switching on my system.

The built adguardhome.service unit is identical to the working one on my system (`/nix/store/xhz9dkj7bcaq31drfl64r1kg2jlpqsb8-unit-adguardhome.service`), so I'm optimistic.
