From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: disable static PIE
Date: Sun, 20 Jun 2021 20:14:08 +0000
Message-ID: <122586.c864605987@nixpkgs.nixlore.dev>
In-Reply-To: <122586@nixpkgs.nixlore.dev>
References: <122586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122586#issuecomment-864605987
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, glibc maintainers do not really like / care about static linking, and it shows in some places, for example networking functionality.

We have `glibc.static` in nixpkgs nowadays, although it does not seem to see much use. Changing `pkgsStatic` to use that by default could be an interesting experiment.
