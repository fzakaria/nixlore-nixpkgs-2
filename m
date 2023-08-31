From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mautrix: 0.20.0 -> 0.20.1
Date: Thu, 31 Aug 2023 11:13:03 +0000
Message-ID: <252537.r1604521750@nixpkgs.nixlore.dev>
In-Reply-To: <252537@nixpkgs.nixlore.dev>
References: <252537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252537#pullrequestreview-1604521750
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a potentially breaking change as the `--base-config` flag [has been removed](https://github.com/mautrix/python/commit/9b67b17ac4927f63cc9a71dc450b9296c849b3ab) and it is still used in nixpkgs.

https://github.com/NixOS/nixpkgs/blob/a8a195ce94c8868d5d9414e999e66e10225fcb0d/nixos/modules/services/matrix/mautrix-telegram.nix#L162
