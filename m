From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] haskellPackages: update stackage and hackage
Date: Tue, 24 Aug 2021 08:31:08 +0000
Message-ID: <135453.c904435921@nixpkgs.nixlore.dev>
In-Reply-To: <135453@nixpkgs.nixlore.dev>
References: <135453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135453#issuecomment-904435921
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is strange since the build does appear to finish. I wonder what ended up going wrong?

My guess is that it's https://github.com/NixOS/nix/issues/3605 which is darwin-only and it didn't get reported because it's not the kind of error that is expected. Speculation though.
