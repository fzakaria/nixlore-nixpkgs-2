From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-sdk-crypto-nodejs: 0.1.0-beta.2 -> 0.1.0-beta.3
Date: Thu, 30 Mar 2023 21:30:56 +0000
Message-ID: <220317.c1490990662@nixpkgs.nixlore.dev>
In-Reply-To: <220317@nixpkgs.nixlore.dev>
References: <220317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220317#issuecomment-1490990662
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the FOD for this package was silently broken in #221716 when it was missed and not converted

I'm really not certain what the way to deal with that is, but I'm assuming this package needs to be converted to use `importCargoLock` using the script at `maintainers/scripts/convert-to-import-cargo-lock.sh`
