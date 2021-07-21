From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tdesktop: fix calls and voice chat and clean up tg_owt
Date: Wed, 21 Jul 2021 22:57:36 +0000
Message-ID: <130827.c884549886@nixpkgs.nixlore.dev>
In-Reply-To: <130827@nixpkgs.nixlore.dev>
References: <130827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130827#issuecomment-884549886
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's worth to update the comment about rlottie/libtgvoip/mapbox-variant? mapbox-variant is not used for a long time, bundled rlottie is patched, non-bundled libtgvoip doesn't update its build scripts to the actual state. `-DTDESKTOP_USE_PACKAGED_TGVOIP=ON` and `-DDESKTOP_APP_USE_PACKAGED_RLOTTIE=ON` don't exist for a long time, tdesktop always uses autodetect and fallbacks to bundled copies.
