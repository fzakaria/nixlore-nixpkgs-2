From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modprobe options in stage-1
Date: Mon, 21 Feb 2022 21:07:29 +0000
Message-ID: <157839.c1047228830@nixpkgs.nixlore.dev>
In-Reply-To: <157839@nixpkgs.nixlore.dev>
References: <157839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157839#issuecomment-1047228830
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha! I found that `f2fs` is blacklisted for me because I import `<nixpkgs/nixos/modules/profiles/hardened.nix>` and `f2fs` counts as insufficiently audited.
So, seems like it worked unintendedly before.
