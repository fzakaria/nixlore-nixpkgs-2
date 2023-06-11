From: "shortcord" <shortcord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndi: unpackPhase without interpolation of src
Date: Sun, 11 Jun 2023 20:38:48 +0000
Message-ID: <237249.c1586330046@nixpkgs.nixlore.dev>
In-Reply-To: <237249@nixpkgs.nixlore.dev>
References: <237249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237249#issuecomment-1586330046
X-GitHub-Login: shortcord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the fix to successfully use `overrideAttrs` on *ndi*. While *ndi* itself still fails as is being discussed in the mentioned issue, the `overrideAttrs` now work as expected. Tested on `x86_64-linux`.
