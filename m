From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: enable build on aarch64-darwin (aka Apple Silicon)
Date: Tue, 24 Aug 2021 16:51:04 +0000
Message-ID: <135345.c904811198@nixpkgs.nixlore.dev>
In-Reply-To: <135345@nixpkgs.nixlore.dev>
References: <135345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135345#issuecomment-904811198
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied suggestions by @domenkozar in 3fe098d20f0961ca21d4c150cc5e6a9716973c48 and 5226d5017553fbe6ea29588af5d767fc9a4d6b1e

I confirm these two commits fix the `Killed: 9` issue from above 🎉  and they are both necessary in order to fix the issue.

cc @thefloweringash for the darwin.signingUtils changes
