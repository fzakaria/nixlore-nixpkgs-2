From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/caddy: add support for caddy v2 (take 2)
Date: Wed, 09 Sep 2020 06:35:09 +0000
Message-ID: <97217.c689338982@nixpkgs.nixlore.dev>
In-Reply-To: <97217@nixpkgs.nixlore.dev>
References: <97217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97217#issuecomment-689338982
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, it should be moved to the `Unit` section along with `StartLimitBurst`. I think you should file an issue, since this problem is present in other services (grepping for `StartLimitIntervalSec` and `StartLimitBurst` reveals that other modules are using these options, and that they're also in the `Service` section).
