From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskell-updates] Packages fail with a linker error on darwin
Date: Mon, 03 Jan 2022 15:35:07 +0000
Message-ID: <152859.c1004173563@nixpkgs.nixlore.dev>
In-Reply-To: <152859@nixpkgs.nixlore.dev>
References: <152859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152859#issuecomment-1004173563
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Thanks for looking into this, I was able to confirm your findings and cause a rebuild of the relevant derivations by changing their derivation hash.
