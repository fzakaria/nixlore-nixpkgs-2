From: "pradyuman" <pradyuman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyper: 2.1.2 -> 3.1.0-canary.4
Date: Wed, 24 Jun 2020 14:47:20 +0000
Message-ID: <91153.c648867024@nixpkgs.nixlore.dev>
In-Reply-To: <91153@nixpkgs.nixlore.dev>
References: <91153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91153#issuecomment-648867024
X-GitHub-Login: pradyuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timstott Just realized that I actually have Hyper installed on macOS so that what I was calling on accident there (super dumb by me, I know). I didn't look into the derivation itself too much and glossed over the fact that it's not being built from source.

I just cleaned up the file a bit and decided to upgrade to 3.1.0-canary.4 which is stable according to https://github.com/vercel/hyper/issues/4194. This brings with it a lot of upgrades including electron 6. Mind trying again to see if this fixes things?
