From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2023-06-06 -> unstable-2023-08-07
Date: Wed, 09 Aug 2023 21:18:28 +0000
Message-ID: <246447.c1672163684@nixpkgs.nixlore.dev>
In-Reply-To: <246447@nixpkgs.nixlore.dev>
References: <246447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246447#issuecomment-1672163684
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update for the record on why we were living in different realities here: unstable, for anyone not breaking on a hash mismatch, is running stale code from unstable-2023-06-06 which is before the change to a mandatory hmac_key setting.

`services.invidious.enable = true;` by itself *does* in fact work for current versions on nixos/nixpkgs.

So this PR *is* in fact a good time to slow down and properly address the new config requirement.

Sorry for my part in the confusion here.
