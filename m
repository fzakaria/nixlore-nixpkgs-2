From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timidity: add enableVorbis option
Date: Mon, 12 Jun 2023 08:22:24 +0000
Message-ID: <201828.r1474327696@nixpkgs.nixlore.dev>
In-Reply-To: <201828@nixpkgs.nixlore.dev>
References: <201828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201828#pullrequestreview-1474327696
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you add a `passthru.tests` as described in https://nixos.org/manual/nixpkgs/stable/#ssec-nixos-tests-linking?

Also, why don't the tests run on darwin? I can't find any place forbidding this.
