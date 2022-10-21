From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive-unstable: 2020-02-15 -> 2022-05-19
Date: Fri, 21 Oct 2022 22:39:35 +0000
Message-ID: <196828.c1287502788@nixpkgs.nixlore.dev>
In-Reply-To: <196828@nixpkgs.nixlore.dev>
References: <196828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196828#issuecomment-1287502788
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @risicle, I don't have a Mac so I cannot test it. Looking at the libfive sources it seems like https://github.com/libfive/libfive/issues/470 was meant to fix it, but alas it doesn't seem to work for you sadly. There is also https://github.com/libfive/libfive/issues/462 complaining about similar things that I have to be honest I haven't fully comprehended but seems like 10.15 should work? I can only remove `darwin` from the list of supported platforms, I cannot think of anything else
