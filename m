From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hdate: init 0.10.2
Date: Thu, 06 May 2021 23:16:14 +0000
Message-ID: <120250.c833938542@nixpkgs.nixlore.dev>
In-Reply-To: <120250@nixpkgs.nixlore.dev>
References: <120250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120250#issuecomment-833938542
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's what I get from `nix-review` per default. `test_webhook_handle_get_config` doesn't always fail.

That's a shame. Please try `nix-build -A home-assistant` instead, possibly with `--check`.
