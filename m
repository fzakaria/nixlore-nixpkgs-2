From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.hahomematic: 0.9.1 -> 0.12.0
Date: Mon, 03 Jan 2022 19:55:13 +0000
Message-ID: <152989.c1004320356@nixpkgs.nixlore.dev>
In-Reply-To: <152989@nixpkgs.nixlore.dev>
References: <152989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152989#issuecomment-1004320356
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mweinelt I agree but it shouldn't hold the merge as the previous version also didn't enable it.

We rely very much on enabled tests in a language a fragile as python. As this is only a leaf package right now the impact of holding it back shouldn't be too grave anyway.
