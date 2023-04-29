From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx-redux: init at 0093bea292920f1d1c3eb7515026b4153fe2e926
Date: Sat, 29 Apr 2023 06:26:24 +0000
Message-ID: <227972.c1528684356@nixpkgs.nixlore.dev>
In-Reply-To: <227972@nixpkgs.nixlore.dev>
References: <227972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227972#issuecomment-1528684356
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may have already tried this, but how about specifying the `MA_NO_RUNTIME_LINKING` option in miniaudio?
It seems that `MA_ENABLE_JACK` can also be set as a compile option.
https://miniaud.io/docs/manual/index.html#Building
