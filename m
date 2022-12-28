From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Wed, 28 Dec 2022 19:46:47 +0000
Message-ID: <205636.r1231917331@nixpkgs.nixlore.dev>
In-Reply-To: <205636@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#pullrequestreview-1231917331
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've added a separate `hooksTemplated` option for literal hooks. Setting this option implies `enableTemplate`.

I did not use `either hookType str` because of https://github.com/NixOS/nixpkgs/issues/207962.

I think this is ready now, though a final review wouldn't hurt.

Reviewed-by: ncfavier <ncfavier@users.noreply.github.com>
