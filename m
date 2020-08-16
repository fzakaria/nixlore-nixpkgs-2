From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] haskellPackages.hls-ghcide: Fix hydra-build
Date: Sun, 16 Aug 2020 18:41:54 +0000
Message-ID: <95611.c674562100@nixpkgs.nixlore.dev>
In-Reply-To: <95611@nixpkgs.nixlore.dev>
References: <95611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95611#issuecomment-674562100
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, perfect. The out-paths remain unchanged.

Although I just realize: This disables errors for multiple overrides in the same file. need to rearrange.
