From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iosevka{,-bin}: 15.5.2 -> 15.6.3
Date: Wed, 10 Aug 2022 17:30:36 +0000
Message-ID: <185824.c1211030457@nixpkgs.nixlore.dev>
In-Reply-To: <185824@nixpkgs.nixlore.dev>
References: <185824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185824#issuecomment-1211030457
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened https://github.com/be5invis/Iosevka/issues/1394.

For what it's worth, we were disabling build logs (probably because they were too noisy), so that's why nobody saw any output:
https://github.com/NixOS/nixpkgs/blob/e322b140209ecf72300f171e6f7d4274120ebc0f/pkgs/data/fonts/iosevka/default.nix#L111
