From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix wait-online on networking.useDHCP default configuration
Date: Mon, 02 Oct 2023 21:58:19 +0000
Message-ID: <258345.c1743828353@nixpkgs.nixlore.dev>
In-Reply-To: <258345@nixpkgs.nixlore.dev>
References: <258345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258345#issuecomment-1743828353
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright I have pulled out the `multi-user.target` fix commit and moved it to here: https://github.com/NixOS/nixpkgs/pull/258680

*This* PR can then be merged to fix networkd, leaving the false dependency intact, and then we can work on fixing up the false dependency separately.
