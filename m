From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghcjs: init at 8.10.7
Date: Tue, 21 Sep 2021 09:52:20 +0000
Message-ID: <137066.c923818786@nixpkgs.nixlore.dev>
In-Reply-To: <137066@nixpkgs.nixlore.dev>
References: <137066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137066#issuecomment-923818786
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@angerman I don't think ghcjs' (Haskell) dependency closure is the problem (if you mean that). The problem is rather the `/lib/js-ghcjs-ghcjs-8.10.7-ghc8_10_7` (3.8 GB) directory which is probably necessary as it contains the bundled packages for the compilation target.
