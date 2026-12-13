From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sun, 13 Dec 2026 18:18:43 +0000
Message-ID: <552103.c7677667068@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7677667068
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, that's an override, taking `stalwart_1` from `master`, setting `stalwartEnterprise = true;` and adapting some `CARGO_*` env vars to speed up the build.
> But the resulting binary is a regular Stalwart 1.2.3 (to be updated to 1.2.4 now) supporting the enterprise entities:

ahh i see.. i'll have to pull the schema from 1.2.4 and do some manual testing
