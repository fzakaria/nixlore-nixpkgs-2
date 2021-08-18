From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: 91.0 -> 91.0.1; firefox-esr-91: 91.0esr -> 91.0.1esr; firefox-esr-78: 78.12.0esr -> 78.13.0esr
Date: Wed, 18 Aug 2021 12:55:07 +0000
Message-ID: <134584.c901091063@nixpkgs.nixlore.dev>
In-Reply-To: <134584@nixpkgs.nixlore.dev>
References: <134584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134584#issuecomment-901091063
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thunderbird

Should we revert https://github.com/NixOS/nixpkgs/pull/130116/commits/711d674e1322a8ccdbf985322468da87a141bc9c and re-apply it just before the 21.11 release to make backporting easier in the meanwhile? It's just a cosmetic change to not have `ffversion` in the thunderbird `packages.nix`.
