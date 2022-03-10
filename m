From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: Fix NVENC, NVDEC acceleration
Date: Thu, 10 Mar 2022 10:31:56 +0000
Message-ID: <163491.r905630249@nixpkgs.nixlore.dev>
In-Reply-To: <163491@nixpkgs.nixlore.dev>
References: <163491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163491#pullrequestreview-905630249
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a GPU in my jellyfin server to verify/test but the value of `RestrictAddressFamilies` and the [removal](https://github.com/jellyfin/jellyfin/commit/92448ffabd3236b6637492f0937d252d9d35d0ad) of `ProtectClock = true;` now match the [upstream service file](https://github.com/jellyfin/jellyfin/blob/1e80ba0462845a6ee5f7deb048b89d55ab90649c/debian/jellyfin.service).
