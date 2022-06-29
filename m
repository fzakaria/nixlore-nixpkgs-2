From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `linux_zen` & `linux_lqx`: unify, add `updateScript` & `linux_lqx` -> 5.18.7
Date: Wed, 29 Jun 2022 12:54:14 +0000
Message-ID: <161773.r1023309898@nixpkgs.nixlore.dev>
In-Reply-To: <161773@nixpkgs.nixlore.dev>
References: <161773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161773#pullrequestreview-1023309898
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

About the `update-zen.py`

- Running it without arguments, results in `Exception: Update variant expected`;
- Running it with the wrong arguments, results in `Exception: Unexepected variant instead of 'zen' or 'lqx'`;
- Running it with `zen` takes some time but seems to work as expected.

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
