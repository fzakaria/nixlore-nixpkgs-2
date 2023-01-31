From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: unstable-2022-09-06 -> unstable-2023-03-31
Date: Tue, 31 Jan 2023 23:09:10 +0000
Message-ID: <213619.c1411198541@nixpkgs.nixlore.dev>
In-Reply-To: <213619@nixpkgs.nixlore.dev>
References: <213619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213619#issuecomment-1411198541
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either way, this will at best be an imperfect approximation of the version of plasmashell that's actually running.

Is `kbroadcastnotification` usually present in the environment from which latte-dock is started? This sounds like one of the few situations where calling _that_ one is actually what we want. If so, the only reason to disprefer the original behaviour (calling `plasmashell`) is the crash.

So, about the crash: Is the `plasmashell` crash reproducible (it doesn't happen to me in `nix-shell -p plasmashell` using nixpkgs as of 40ef3bb63d4b6cf66aeb8468a0e8349cbc5aa5ca) for you? There was a recent update to plasma (b27befbb8c4b0afa7cf44c57cf748ef39d112d23); maybe that fixed the crash?
