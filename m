From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lemmy: Support secret options"
Date: Mon, 03 Jul 2023 09:49:27 +0000
Message-ID: <241200.c1617750315@nixpkgs.nixlore.dev>
In-Reply-To: <241200@nixpkgs.nixlore.dev>
References: <241200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241200#issuecomment-1617750315
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we do this a whole lot, so much so that there's a utils.genJqSecretsReplacementSnippet helper for exactly this kind of thing. the alternative is to pretty much not have secrets support, which is a lot worse than even a one-off solution like this.

I proofread every single module I use and have never encountered this pattern before.

Regardless of previous usage this is _bad_ as it's not a granular secrets injection feature but overrides the whole darn config.
Despite the option naming implying this is a secrets feature, it's not, it's an impure configuration feature.
