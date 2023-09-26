From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: rename from tor-browser-bundle-bin
Date: Tue, 26 Sep 2023 06:33:24 +0000
Message-ID: <256941.c1734911827@nixpkgs.nixlore.dev>
In-Reply-To: <256941@nixpkgs.nixlore.dev>
References: <256941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256941#issuecomment-1734911827
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another potential issue is that automatic backports may not work any more because of the directory rename from `pkgs/applications/networking/browsers/{tor-browser-bundle-bin -> tor-browser}/`.

We may have to manually backport for some time after the next nixpkgs release, maybe for 2-4 months (2 months until 23.11 + 2 more months of backports to 23.05 until its EOL?).
