From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.config.allowUnfreePredicate does not work with flakes
Date: Sat, 03 Apr 2021 09:17:15 +0000
Message-ID: <118115.c812838996@nixpkgs.nixlore.dev>
In-Reply-To: <118115@nixpkgs.nixlore.dev>
References: <118115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118115#issuecomment-812838996
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee you should be able to work around the cached failure thing by deleting `~/.cache/nix/eval-cache-v2`.

IIRC there's no flag to force a re-evaluation although it seems possible on a low-level in the code. Since I got bitten by this in the past, I guess I'll file a patch for this against Nix :)
