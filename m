From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: allow all lints
Date: Wed, 24 May 2023 19:04:33 +0000
Message-ID: <225938.c1561786012@nixpkgs.nixlore.dev>
In-Reply-To: <225938@nixpkgs.nixlore.dev>
References: <225938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225938#issuecomment-1561786012
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what would our ideal situation be?

I'm lean towards not ignoring this globally. When we encountering a `deny(warnings)` bomb, PR the upstream to remove the future-incompatibility friction, by maybe moving it into their CI. If the upstream does not cooperating, we either patch it (just one-line substitution!), or toggle the flag package-wise. In other words, I treat `deny(warnings)` as an upstream issue, not a packaging issue.
